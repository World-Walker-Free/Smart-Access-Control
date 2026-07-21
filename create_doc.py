# -*- coding: utf-8 -*-
"""生成报告关键代码 Word 文档"""
from docx import Document
from docx.shared import Pt, Cm, RGBColor
from docx.enum.text import WD_ALIGN_PARAGRAPH
from docx.enum.style import WD_STYLE_TYPE
import os

doc = Document()

# ========== 页面设置 ==========
for section in doc.sections:
    section.page_width = Cm(21)
    section.page_height = Cm(29.7)
    section.top_margin = Cm(2.54)
    section.bottom_margin = Cm(2.54)
    section.left_margin = Cm(3.18)
    section.right_margin = Cm(3.18)

# ========== 样式设置 ==========
style = doc.styles['Normal']
style.font.name = '宋体'
style.font.size = Pt(12)
style.paragraph_format.line_spacing = 1.5

for level in [1, 2, 3]:
    hs = doc.styles[f'Heading {level}']
    hs.font.name = '黑体'
    hs.font.size = Pt([0, 16, 14, 12][level])
    hs.font.bold = True

# ========== 辅助函数 ==========
def add_code_block(doc, code, lang=""):
    """添加代码块"""
    for line in code.strip().split('\n'):
        p = doc.add_paragraph()
        p.paragraph_format.space_before = Pt(0)
        p.paragraph_format.space_after = Pt(0)
        p.paragraph_format.line_spacing = 1.0
        run = p.add_run(line)
        run.font.name = 'Consolas'
        run.font.size = Pt(9)
        run.font.color.rgb = RGBColor(0x1F, 0x1F, 0x1F)

def add_caption(doc, text):
    """添加图片/代码标题"""
    p = doc.add_paragraph()
    p.alignment = WD_ALIGN_PARAGRAPH.CENTER
    run = p.add_run(text)
    run.font.size = Pt(10)
    run.font.italic = True
    run.font.color.rgb = RGBColor(0x59, 0x59, 0x59)

# ========== 标题 ==========
title = doc.add_heading('关键代码清单', level=1)

# ==========================================
# 6.1 FPGA 主程序
# ==========================================
doc.add_heading('一、FPGA 固件代码 (Keil C)', level=2)

doc.add_heading('1.1 寄存器定义头文件', level=3)
p = doc.add_paragraph()
p.add_run('文件路径：').bold = True
p.add_run('bsp_bluetooth/bsp_bluetooth.h')

code_h = '''#ifndef _BSP_BLUETOOTH_H_
#define _BSP_BLUETOOTH_H_

#include <stdint.h>

/* AXI UARTLite 寄存器 (PG142)
 * 0x00: RX FIFO (只读)   0x04: TX FIFO (只写)
 * 0x08: Status (只读)     bit0=RX有数据  bit2=TX空
 */
#define UART_BASE       0x40600000
#define UART_RX_REG     (*(volatile uint32_t *)(UART_BASE + 0x00))
#define UART_TX_REG     (*(volatile uint32_t *)(UART_BASE + 0x04))
#define UART_STAT_REG   (*(volatile uint32_t *)(UART_BASE + 0x08))

/* AXI GPIO 寄存器 (PG144), 4-bit 全输出
 * 0x00: 数据寄存器  0x04: 三态控制
 * bit0=L16LED  bit1=J15LED  bit2=蜂鸣器  bit3=舵机
 */
#define GPIO_BASE       0x40000000
#define GPIO_DATA       (*(volatile uint32_t *)(GPIO_BASE + 0x00))
#define GPIO_TRI        (*(volatile uint32_t *)(GPIO_BASE + 0x04))

/* VGA 控制器寄存器
 * 0x00: mode (00=READY 01=OPEN 10=WARNING 11=NOTYOU)
 * 0x04: user_code (1=AKR 2=YFF 3=LGT)
 */
#define VGA_BASE        0x40700000
#define VGA_MODE        (*(volatile uint32_t *)(VGA_BASE + 0x00))
#define VGA_USER        (*(volatile uint32_t *)(VGA_BASE + 0x04))

void BT_init(void);
void BT_send_Char(char ch);
void BT_send_String(const char *str);

#endif'''
add_code_block(doc, code_h)

doc.add_heading('1.2 主控制程序', level=3)
p = doc.add_paragraph()
p.add_run('文件路径：').bold = True
p.add_run('Keil_LED/main.c')

code_main = '''#include "bsp_bluetooth.h"

static void delay(volatile unsigned int n)
{
    while (n--) __asm volatile("nop");
}
static void delay_us(volatile unsigned int us)
{
    volatile unsigned int i;
    for (i = 0; i < us * 5; i++) __asm volatile("nop");
}

/* 舵机: bit3, 50Hz, 0.5ms=0度, 1.17ms=90度 */
#define SERVO_PIN   0x08
static void servo_pulse(unsigned int pulse_us)
{
    GPIO_DATA |= SERVO_PIN;
    delay_us(pulse_us);
    GPIO_DATA &= ~SERVO_PIN;
}

/* 蜂鸣器: bit2 */
#define BUZZER_PIN  0x04
static void buzzer_short(void)   { GPIO_DATA|=BUZZER_PIN; delay(500000); GPIO_DATA&=~BUZZER_PIN; }
static void buzzer_long(void)    { GPIO_DATA|=BUZZER_PIN; delay(5000000); GPIO_DATA&=~BUZZER_PIN; }
static void buzzer_double(void)  {
    GPIO_DATA|=BUZZER_PIN; delay(300000); GPIO_DATA&=~BUZZER_PIN;
    delay(200000);
    GPIO_DATA|=BUZZER_PIN; delay(300000); GPIO_DATA&=~BUZZER_PIN;
}

int main(void)
{
    char buf[16]; int idx = 0;
    BT_init();
    GPIO_DATA = 0x01;
    VGA_MODE = 0x00;  /* READY */

    for (;;) {
        if (UART_STAT_REG & (1u << 0)) {  /* RX有数据 */
            char c = (char)(UART_RX_REG & 0xFF);
            if (c == '\\r' || c == '\\n') {
                buf[idx] = '\\0';
                if (buf[0]=='o' && buf[1]=='p' && buf[2]=='e' && buf[3]=='n') {
                    VGA_MODE = 0x01;  /* OPEN */
                    buzzer_short();
                    unsigned int t;
                    for (t=0; t<150; t++) { servo_pulse(1170); delay_us(20000-1170); }
                    GPIO_DATA = 0x0A; delay(20000000); GPIO_DATA = 0x01;
                    for (t=0; t<50; t++)  { servo_pulse(500); delay_us(20000-500); }
                    VGA_MODE = 0x00;  /* READY */
                }
                else if (buf[0]=='w' && buf[6]=='g') {
                    VGA_MODE = 0x02; buzzer_long();
                    volatile unsigned int i;
                    for (i=0;i<15;i++) { GPIO_DATA=0x07;delay(1000000);GPIO_DATA=0x04;delay(1000000); }
                    GPIO_DATA=0x01; VGA_MODE=0x00;
                }
                else if (buf[0]=='n') {
                    VGA_MODE = 0x03; buzzer_double();
                    volatile unsigned int i;
                    for (i=0;i<15;i++) { GPIO_DATA=0x07;delay(1000000);GPIO_DATA=0x04;delay(1000000); }
                    GPIO_DATA=0x01; VGA_MODE=0x00;
                }
                else if (buf[0]=='u') { VGA_USER = buf[4]-'0'; }
                idx = 0;
            } else if (idx < 15) { buf[idx++] = c; }
        }
    }
}'''
add_code_block(doc, code_main)

# ==========================================
# 6.2 VGA 控制器
# ==========================================
doc.add_heading('二、VGA 文字控制器 (Verilog)', level=2)
p = doc.add_paragraph()
p.add_run('文件路径：').bold = True
p.add_run('ARM3.srcs/sources_1/new/vga_text_top.v')
doc.add_paragraph('简化展示核心逻辑，省略字体ROM中重复的字符数据。')

code_vga = '''module vga_text_top(
    input clk, input rst,
    // AXI Slave
    input [31:0] s_axi_awaddr, input s_axi_awvalid, output s_axi_awready,
    input [31:0] s_axi_wdata,  input s_axi_wvalid,  output s_axi_wready,
    output [1:0] s_axi_bresp,  output s_axi_bvalid,  input s_axi_bready,
    input [31:0] s_axi_araddr, input s_axi_arvalid, output s_axi_arready,
    output [31:0] s_axi_rdata, output [1:0] s_axi_rresp, output s_axi_rvalid,
    input s_axi_rready,
    // VGA
    output [3:0] vga_r, output [3:0] vga_g, output [3:0] vga_b,
    output vga_hs, output vga_vs
);

reg [1:0] mode;        // 00=READY 01=OPEN 10=WARNING 11=NOTYOU
reg [1:0] user_code;   // 1=AKR 2=YFF 3=LGT

/* --- AXI 写逻辑 --- */
assign s_axi_awready=1; assign s_axi_wready=1; assign s_axi_bresp=0;
assign s_axi_bvalid=1;  assign s_axi_arready=1; assign s_axi_rresp=0;
assign s_axi_rvalid=1;
assign s_axi_rdata=(s_axi_araddr[3:2]==0)?{30'd0,mode}:{30'd0,user_code};
always @(posedge clk) begin
    if (!rst) begin mode<=0; user_code<=0; end
    else if (s_axi_wvalid) begin
        case(s_axi_awaddr[3:2])
            2'd0: mode<=s_axi_wdata[1:0];
            2'd1: user_code<=s_axi_wdata[1:0];
        endcase
    end
end

/* --- 像素时钟 50M→25M --- */
reg pclk_d;
always @(posedge clk) pclk_d<=~pclk_d;
wire pclk=pclk_d;

/* --- VGA 时序 640x480@60Hz --- */
reg [9:0] hc,vc;
always @(posedge pclk) begin
    if(hc==799)begin hc<=0; vc<=(vc==524)?0:vc+1; end else hc<=hc+1;
end
wire active=(hc<640)&&(vc<480);
assign vga_hs=~((hc>=656)&&(hc<752));  // 低电平有效
assign vga_vs=~((vc>=490)&&(vc<492));

/* --- 文字区域 + 字体ROM + 颜色输出(省略) --- */
// ... 完整代码见源文件 vga_text_top.v

endmodule'''
add_code_block(doc, code_vga)

# ==========================================
# 6.3 Python 人脸识别
# ==========================================
doc.add_heading('三、Python 人脸识别程序', level=2)
p = doc.add_paragraph()
p.add_run('文件路径：').bold = True
p.add_run('smart_door/face_door.py')
doc.add_paragraph('以下为核心识别与控制逻辑，省略 GUI 部分。')

code_py = '''# 人脸识别引擎
class FaceEngine:
    def __init__(self):
        self.known_encodings = []
        self.known_names = []
        self.load_faces()

    def load_faces(self):
        """加载 known_faces/ 下所有照片，提取128维特征向量"""
        dir_path = Path(KNOWN_FACES_DIR)
        for fp in dir_path.glob("*.jpg"):
            image = face_recognition.load_image_file(str(fp))
            encs = face_recognition.face_encodings(image)
            for enc in encs:
                self.known_encodings.append(enc)
                self.known_names.append(fp.stem)

    def recognize(self, frame):
        """识别画面中的人脸，返回 (人名或None, 位置列表, 名字列表)"""
        small = cv2.resize(frame, (0, 0), fx=FRAME_SCALE, fy=FRAME_SCALE)
        rgb = cv2.cvtColor(small, cv2.COLOR_BGR2RGB)
        locations = face_recognition.face_locations(rgb, model="hog")
        encodings = face_recognition.face_encodings(rgb, locations)
        face_names = []
        best_name = None
        for enc in encodings:
            name = "Unknown"
            matches = face_recognition.compare_faces(
                self.known_encodings, enc, tolerance=TOLERANCE)
            if any(matches):
                distances = face_recognition.face_distance(
                    self.known_encodings, enc)
                idx = np.argmin(distances)
                if matches[idx]:
                    name = self.known_names[idx]
                    best_name = name
            face_names.append(name)
        return best_name, face_names


# 3秒计时判定逻辑 (在主循环中)
if best_name == self.current_user_name:
    # 持续正确3秒 → 发送 open
    if elapsed >= 3.0:
        self.bt.send("open")
        self.log(f"✓ [{best_name}] → 发送 open")
elif best_name and best_name != self.current_user_name:
    # 其他已知人脸3秒 → 发送 notyou
    if elapsed >= 3.0:
        self.bt.send("notyou")
else:
    # 未知人脸3秒 → 发送 warning
    if elapsed >= 3.0:
        self.bt.send("warning")'''
add_code_block(doc, code_py)

# ==========================================
# 6.4 数据库
# ==========================================
doc.add_heading('四、MySQL 数据库建表', level=2)

code_sql = '''CREATE DATABASE IF NOT EXISTS person
  DEFAULT CHARACTER SET utf8mb4;

USE person;

CREATE TABLE IF NOT EXISTS users (
  id       INT AUTO_INCREMENT PRIMARY KEY,
  phone    VARCHAR(20)  NOT NULL UNIQUE,
  password VARCHAR(100) NOT NULL,
  name     VARCHAR(50)  DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO users (phone, password, name) VALUES
  ('13800000000', '123456', 'test'),
  ('15753263108', '123456', 'akr'),
  ('18041568972', '123456', 'yff'),
  ('18629665850', '123456', 'lgt');'''
add_code_block(doc, code_sql)

# ==========================================
# 6.5 通信协议
# ==========================================
doc.add_heading('五、通信协议说明', level=2)

doc.add_paragraph('PC端 Python 与 FPGA 端 Cortex-M3 之间通过蓝牙串口通信，波特率 115200bps，8数据位，无校验。')

doc.add_heading('5.1 指令格式', level=3)

# 创建表格
table = doc.add_table(rows=6, cols=3, style='Table Grid')
headers = ['指令', '发送方', '功能']
for i, h in enumerate(headers):
    table.rows[0].cells[i].text = h

data = [
    ['open', 'PC → FPGA', '开门：舵机转90度+蜂鸣器短响+VGA绿屏'],
    ['warning', 'PC → FPGA', '警告：两灯闪+蜂鸣器长鸣+VGA红屏'],
    ['notyou', 'PC → FPGA', '非本人：两灯闪+蜂鸣器双响+VGA橙屏'],
    ['user1~3', 'PC → FPGA', '设置VGA显示用户名(1=AKR 2=YFF 3=LGT)'],
    ['字符回显', 'FPGA → PC', '收到的字符原样回传，用于调试确认'],
]
for r, row_data in enumerate(data):
    for c, val in enumerate(row_data):
        table.rows[r+1].cells[c].text = val

doc.add_heading('5.2 VGA 寄存器映射', level=3)

table2 = doc.add_table(rows=5, cols=3, style='Table Grid')
headers2 = ['偏移地址', '名称', '功能']
for i, h in enumerate(headers2):
    table2.rows[0].cells[i].text = h

data2 = [
    ['0x40700000', 'mode (2bit)', '00=READY蓝 01=OPEN绿 10=WARNING红 11=NOTYOU橙'],
    ['0x40700004', 'user_code (2bit)', '0=无 1=AKR 2=YFF 3=LGT'],
    ['0x40000000', 'GPIO_DATA (4bit)', 'bit0-3: LED/蜂鸣器/舵机'],
    ['0x40600004', 'UART_TX', '写入字节发送到蓝牙'],
]
for r, row_data in enumerate(data2):
    for c, val in enumerate(row_data):
        table2.rows[r+1].cells[c].text = val

# ========== 保存 ==========
output_path = r"C:\Users\akr\shudianshiyan\ARM4\关键代码清单.docx"
doc.save(output_path)
print(f"Word 文档已保存: {output_path}")
