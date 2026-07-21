# -*- coding: utf-8 -*-
"""
智能门禁系统 - 人脸识别 + 蓝牙控制
依赖: conda install pymysql pyserial opencv face-recognition numpy
"""

import cv2
import face_recognition
import numpy as np
import serial
import serial.tools.list_ports
import pymysql
import time
import os
import threading
import tkinter as tk
from tkinter import messagebox, ttk
from pathlib import Path
from datetime import datetime


# ========== 配置 ==========
KNOWN_FACES_DIR = r""
FRAME_SCALE = 0.5
TOLERANCE = 0.5
FONT = cv2.FONT_HERSHEY_DUPLEX

DB_CONFIG = {
    "host": "",
    "user": "root",
    "password": "",
    "database": "person",
    "charset": "utf8mb4"
}

# 人脸识别名 → 数据库 name 的映射 (文件名即人名, 与数据库 name 字段一致)
# known_faces/akr.jpg → 匹配数据库 name='akr' → 找到 phone


# ========== 人脸识别引擎 ==========
class FaceEngine:
    def __init__(self):
        self.known_encodings = []
        self.known_names = []
        self.load_faces()

    def load_faces(self):
        dir_path = Path(KNOWN_FACES_DIR)
        if not dir_path.exists():
            print(f"[!] 人脸目录不存在: {KNOWN_FACES_DIR}")
            return
        extensions = {"*.jpg", "*.jpeg", "*.png", "*.bmp"}
        files = []
        for ext in extensions:
            files.extend(dir_path.glob(ext))
        for fp in sorted(files):
            image = face_recognition.load_image_file(str(fp))
            encs = face_recognition.face_encodings(image)
            for enc in encs:
                self.known_encodings.append(enc)
                self.known_names.append(fp.stem)
        print(f"[OK] 加载 {len(self.known_names)} 张人脸: {self.known_names}")

    def recognize(self, frame):
        """返回 (name, face_names) — name 是最佳匹配, face_names 是所有检测到的"""
        small = cv2.resize(frame, (0, 0), fx=FRAME_SCALE, fy=FRAME_SCALE)
        rgb = cv2.cvtColor(small, cv2.COLOR_BGR2RGB)
        locations = face_recognition.face_locations(rgb, model="hog")
        encodings = face_recognition.face_encodings(rgb, locations)

        face_names = []
        best_name = None
        for enc in encodings:
            name = "Unknown"
            if self.known_encodings:
                matches = face_recognition.compare_faces(self.known_encodings, enc, tolerance=TOLERANCE)
                if any(matches):
                    distances = face_recognition.face_distance(self.known_encodings, enc)
                    idx = np.argmin(distances)
                    if matches[idx]:
                        name = self.known_names[idx]
                        best_name = name
            face_names.append(name)

        # 坐标还原
        restored = [(int(t/FRAME_SCALE), int(r/FRAME_SCALE),
                      int(b/FRAME_SCALE), int(l/FRAME_SCALE))
                     for t, r, b, l in locations]
        return best_name, restored, face_names


# ========== 蓝牙串口 ==========
class BTClient:
    def __init__(self):
        self.ser = None

    def get_ports(self):
        ports = serial.tools.list_ports.comports()
        return [f"{p.device} - {p.description}" for p in ports]

    def connect(self, port_name, baud=115200):
        self.ser = serial.Serial(port_name, baud, timeout=2)
        return True

    def send(self, cmd):
        if self.ser and self.ser.is_open:
            self.ser.write((cmd + "\r\n").encode())

    def disconnect(self):
        if self.ser and self.ser.is_open:
            self.ser.close()
        self.ser = None


# ========== 主程序 ==========
class SmartDoorApp:
    def __init__(self):
        self.bt = BTClient()
        self.face_engine = None
        self.running = False
        self.cap = None
        self.current_user_name = ""

        self.root = tk.Tk()
        self.root.title("智能门禁系统 - 人脸识别")
        self.root.geometry("460x650")
        self.root.resizable(False, False)
        self.root.configure(bg="#f0f0f0")

        self.build_login_ui()
        self.root.mainloop()

    # ==========================================
    #              登录界面
    # ==========================================
    def build_login_ui(self):
        self.login_frame = tk.Frame(self.root, bg="#f0f0f0")
        self.login_frame.pack(expand=True)
        tk.Label(self.login_frame, text="智能门禁系统", font=("微软雅黑", 22, "bold"),
                 bg="#f0f0f0").pack(pady=(40, 30))
        tk.Label(self.login_frame, text="手机号", font=("微软雅黑", 11), bg="#f0f0f0").pack(anchor="w", padx=70)
        self.entry_phone = tk.Entry(self.login_frame, font=("微软雅黑", 13), width=28)
        self.entry_phone.pack(pady=(2, 12))
        tk.Label(self.login_frame, text="密码", font=("微软雅黑", 11), bg="#f0f0f0").pack(anchor="w", padx=70)
        self.entry_pwd = tk.Entry(self.login_frame, font=("微软雅黑", 13), width=28, show="*")
        self.entry_pwd.pack(pady=(2, 24))
        tk.Button(self.login_frame, text="登  录", font=("微软雅黑", 13, "bold"),
                  bg="#07C160", fg="white", width=20, height=1, command=self.do_login).pack()

    def do_login(self):
        phone = self.entry_phone.get().strip()
        password = self.entry_pwd.get().strip()
        if not phone or not password:
            messagebox.showwarning("提示", "请输入手机号和密码")
            return
        def run():
            try:
                conn = pymysql.connect(**DB_CONFIG)
                cur = conn.cursor()
                cur.execute("SELECT name FROM users WHERE phone=%s AND password=%s", (phone, password))
                row = cur.fetchone()
                cur.close(); conn.close()
                if row:
                    self.current_user_name = row[0]  # 记录当前登录用户名
                    self.root.after(0, self.show_main_ui)
                else:
                    self.root.after(0, lambda: messagebox.showerror("失败", "手机号或密码错误"))
            except Exception as e:
                msg = str(e)
                self.root.after(0, lambda: messagebox.showerror("错误", f"数据库连接失败:\n{msg}"))
        threading.Thread(target=run, daemon=True).start()

    # ==========================================
    #              主控界面
    # ==========================================
    def show_main_ui(self):
        self.login_frame.destroy()
        self.build_main_ui()

    def build_main_ui(self):
        frame = tk.Frame(self.root, bg="#f0f0f0")
        frame.pack(fill="both", expand=True, padx=15, pady=15)

        tk.Label(frame, text="人脸识别 + 蓝牙门禁", font=("微软雅黑", 14, "bold"),
                 bg="#f0f0f0").pack(pady=(5, 4))

        # 当前登录用户
        self.lbl_user = tk.Label(frame, text=f"当前用户: {self.current_user_name}",
                                 font=("微软雅黑", 11, "bold"), fg="#1989FA", bg="#f0f0f0")
        self.lbl_user.pack(pady=(0, 6))

        # 状态
        self.lbl_status = tk.Label(frame, text="● 未连接", font=("微软雅黑", 11),
                                   fg="#999999", bg="white", anchor="w", padx=10, pady=6)
        self.lbl_status.pack(fill="x", pady=(0, 8))

        # 人脸识别状态
        self.lbl_face = tk.Label(frame, text="人脸: 等待启动", font=("微软雅黑", 11),
                                 fg="#333", bg="white", anchor="w", padx=10, pady=6)
        self.lbl_face.pack(fill="x", pady=(0, 8))

        # COM 口选择
        com_frame = tk.Frame(frame, bg="#f0f0f0")
        com_frame.pack(fill="x", pady=(0, 6))
        tk.Label(com_frame, text="COM:", font=("微软雅黑", 10), bg="#f0f0f0").pack(side="left")
        self.combo_com = ttk.Combobox(com_frame, font=("微软雅黑", 10), width=20, state="readonly")
        self.combo_com.pack(side="left", padx=(4, 8))
        tk.Button(com_frame, text="刷新", font=("微软雅黑", 9), command=self.refresh_ports).pack(side="left")
        tk.Button(com_frame, text="连接", font=("微软雅黑", 9, "bold"),
                  bg="#1989FA", fg="white", command=self.connect_bt).pack(side="left", padx=(4, 0))

        # 启动/停止按钮
        self.btn_start = tk.Button(frame, text="启动人脸识别", font=("微软雅黑", 13, "bold"),
                                   bg="#07C160", fg="white", width=25, height=2,
                                   command=self.start_face)
        self.btn_start.pack(pady=(10, 6))

        self.btn_stop = tk.Button(frame, text="停止", font=("微软雅黑", 11),
                                  bg="#E64340", fg="white", width=25,
                                  state="disabled", command=self.stop_face)
        self.btn_stop.pack(pady=(0, 6))

        # 日志
        self.log_text = tk.Text(frame, font=("Consolas", 9), height=8, state="disabled", bg="white")
        self.log_text.pack(fill="x", pady=(8, 4))

        tk.Button(frame, text="退出登录", font=("微软雅黑", 9),
                  bg="white", fg="#999999", command=self.logout).pack()

        self.refresh_ports()

    def log(self, msg):
        def _log():
            self.log_text.config(state="normal")
            ts = datetime.now().strftime("%H:%M:%S")
            self.log_text.insert(tk.END, f"[{ts}] {msg}\n")
            self.log_text.see(tk.END)
            self.log_text.config(state="disabled")
        self.root.after(0, _log)

    def refresh_ports(self):
        ports = self.bt.get_ports()
        self.combo_com["values"] = ports
        if ports:
            self.combo_com.current(0)

    def connect_bt(self):
        sel = self.combo_com.get()
        if not sel:
            messagebox.showwarning("提示", "请选择 COM 口")
            return
        port = sel.split(" - ")[0].strip()
        def do_connect():
            try:
                self.bt.connect(port)
                # 发送用户名编号给FPGA: user1=AKR, user2=YFF, user3=LGT
                name_map = {"akr": "1", "yff": "2", "lgt": "3"}
                user_num = name_map.get(self.current_user_name, "0")
                self.bt.send(f"user{user_num}")
                self.root.after(0, lambda: (
                    self.lbl_status.config(text=f"● 已连接: {port}", fg="#07C160"),
                    self.log(f"蓝牙已连接 {port}")
                ))
            except Exception as e:
                msg = str(e)
                self.root.after(0, lambda: messagebox.showerror("连接失败", msg))
        threading.Thread(target=do_connect, daemon=True).start()

    # ==========================================
    #           人脸识别 + 蓝牙控制
    # ==========================================
    def start_face(self):
        if not self.bt.ser or not self.bt.ser.is_open:
            messagebox.showwarning("提示", "请先连接蓝牙 COM 口")
            return
        self.running = True
        self.btn_start.config(state="disabled")
        self.btn_stop.config(state="normal")
        self.log("人脸识别已启动")
        threading.Thread(target=self.face_loop, daemon=True).start()

    def stop_face(self):
        self.running = False
        self.btn_start.config(state="normal")
        self.btn_stop.config(state="disabled")
        if self.cap:
            self.cap.release()
            self.cap = None
        cv2.destroyAllWindows()
        self.log("人脸识别已停止")

    def face_loop(self):
        if self.face_engine is None:
            self.log("正在加载人脸数据库...")
            self.face_engine = FaceEngine()

        self.cap = cv2.VideoCapture(0)
        if not self.cap.isOpened():
            self.log("无法打开摄像头!")
            self.root.after(0, lambda: (
                self.btn_start.config(state="normal"),
                self.btn_stop.config(state="disabled")
            ))
            return

        self.log("摄像头就绪, 开始检测...")

        try:
            while self.running:
                # 状态计时
                open_start = None
                wrong_start = None
                result = None  # "open" 或 "warning"

                while self.running and result is None:
                    ret, frame = self.cap.read()
                    if not ret:
                        continue

                    best_name, locations, face_names = self.face_engine.recognize(frame)
                    now = time.time()

                    for (t, r, b, l), name in zip(locations, face_names):
                        color = (0, 255, 0) if name != "Unknown" else (0, 0, 255)
                        cv2.rectangle(frame, (l, t), (r, b), color, 2)
                        cv2.putText(frame, name, (l + 6, b - 6),
                                    FONT, 0.6, (255, 255, 255), 1)

                    if best_name:
                        wrong_start = None

                        # 只有当前登录用户的人脸才算成功
                        if best_name == self.current_user_name:
                            if open_start is None:
                                open_start = now
                                self.log(f"检测到本人: {best_name}, 计时中...")

                            elapsed = now - open_start
                            self.root.after(0, lambda e=elapsed, n=best_name:
                                self.lbl_face.config(text=f"识别中: {n} ({e:.1f}s)", fg="#07C160"))

                            cv2.putText(frame, f"Welcome {best_name}", (10, 40),
                                        FONT, 1.0, (0, 255, 0), 2)

                            if elapsed >= 3.0:
                                result = "open"
                                self.bt.send("open")
                                self.log(f"✓ [{best_name}] → 发送 open")
                                self._log_person(best_name)
                        else:
                            # 检测到其他人脸 → 视为 warning
                            if wrong_start is None:
                                wrong_start = now
                                self.log(f"检测到非本人: {best_name}, 计时中...")

                            elapsed = now - wrong_start
                            self.root.after(0, lambda e=elapsed:
                                self.lbl_face.config(text=f"非本人 ({e:.1f}s)", fg="#E64340"))

                            cv2.putText(frame, "NOT YOU", (10, 40),
                                        FONT, 1.0, (0, 0, 255), 2)

                            if elapsed >= 3.0:
                                result = "notyou"
                                self.bt.send("notyou")
                                self.log(f"✗ [{best_name}] 非本人 → 发送 notyou")

                    else:
                        open_start = None
                        if wrong_start is None:
                            wrong_start = now
                            self.log("未知人脸, 计时中...")

                        elapsed = now - wrong_start
                        self.root.after(0, lambda e=elapsed:
                            self.lbl_face.config(text=f"未知人脸 ({e:.1f}s)", fg="#E64340"))

                        cv2.putText(frame, "WARNING", (10, 40),
                                    FONT, 1.0, (0, 0, 255), 2)

                        if elapsed >= 3.0:
                            result = "warning"
                            self.bt.send("warning")
                            self.log("✗ 识别失败 → 发送 warning")

                    cv2.imshow("Smart Door", frame)
                    if cv2.waitKey(1) & 0xFF == ord('q'):
                        self.running = False
                        return

                # 暂停摄像头, 弹窗
                if self.running and result:
                    cv2.destroyAllWindows()
                    self._show_result_popup(best_name, result)

        finally:
            self.cap.release()
            cv2.destroyAllWindows()

    def _show_result_popup(self, name, result):
        """在主线程弹出结果窗口"""
        event = threading.Event()

        def show():
            popup = tk.Toplevel(self.root)
            popup.title("识别结果")
            popup.geometry("320x220")
            popup.resizable(False, False)
            popup.configure(bg="white")
            popup.grab_set()

            if result == "open":
                bg, fg = "#07C160", "white"
                title, detail = "识别成功", f"欢迎, {name}"
            elif result == "notyou":
                bg, fg = "#FF9900", "white"
                title, detail = "非本人", f"检测到: {name}, 但非当前用户"
            else:
                bg, fg = "#E64340", "white"
                title, detail = "识别失败", "未识别到已授权人员"

            tk.Label(popup, text=title, font=("微软雅黑", 20, "bold"),
                     bg=bg, fg=fg, width=20, height=2).pack(pady=(15, 8))
            tk.Label(popup, text=detail, font=("微软雅黑", 13),
                     bg="white", fg="#333").pack(pady=(0, 15))

            def on_close():
                popup.grab_release()
                popup.destroy()
                event.set()

            tk.Button(popup, text="确 定", font=("微软雅黑", 12, "bold"),
                      bg=bg, fg=fg, width=12, command=on_close).pack()
            popup.protocol("WM_DELETE_WINDOW", on_close)

        self.root.after(0, show)
        event.wait()  # 阻塞直到弹窗关闭

    def _log_person(self, face_name):
        """根据人脸识别名查数据库"""
        def query():
            try:
                conn = pymysql.connect(**DB_CONFIG)
                cur = conn.cursor()
                cur.execute("SELECT phone FROM users WHERE name=%s", (face_name,))
                row = cur.fetchone()
                cur.close(); conn.close()
                if row:
                    self.log(f"  → 手机号: {row[0]}")
            except Exception:
                pass
        threading.Thread(target=query, daemon=True).start()

    def logout(self):
        self.stop_face()
        self.bt.disconnect()
        self.root.destroy()
        SmartDoorApp()


if __name__ == "__main__":
    SmartDoorApp()
