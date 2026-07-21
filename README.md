# 智能门禁系统 (Smart Door Access Control)

基于 ARM Cortex-M3 FPGA SoC + 人脸识别 + 蓝牙通信的智能门禁系统。

## 系统架构

```
PC (Python)                    FPGA (ARM Cortex-M3)              外设
┌──────────────┐   蓝牙串口    ┌──────────────────────┐
│  人脸识别     │ ───────────→ │  UART 接收指令         │
│  (OpenCV +   │              │                      │
│  face_recognition)           │  GPIO 控制            │ → 舵机 (开门)
│              │              │  VGA 显示 (AXI-Lite)  │ → VGA 显示器
│  MySQL 数据库 │              │  蜂鸣器               │ → 蜂鸣器
│  (用户管理)   │              │                      │
└──────────────┘              └──────────────────────┘
```

## 项目结构

```
ARM4/
├── ARM3.srcs/                    # Vivado 工程源码
│   ├── sources_1/bd/design_1/    # Block Design (Cortex-M3 SoC)
│   ├── sources_1/new/            # 自定义 Verilog IP
│   │   ├── vga_text_top.v       # VGA 文字显示 IP (AXI-Lite)
│   │   └── swdio_tri_buffer.v   # SWD 缓冲
│   └── constrs_1/               # 约束文件
│
├── Keil_LED/                     # Cortex-M3 固件 (Keil MDK)
│   ├── main.c                   # 主程序: 蓝牙指令解析、舵机、蜂鸣器
│   ├── bsp_bluetooth/           # 蓝牙 UART 驱动
│   ├── startup.s                # Cortex-M3 启动文件
│   ├── scatter.sct              # 链接脚本
│   └── system_init.c            # 系统初始化
│
├── smart_door/                   # PC 端人脸识别软件
│   ├── face_door.py             # 主程序 (Tkinter GUI)
│   ├── database.sql             # MySQL 数据库脚本
│   └── known_faces/             # 已知人脸图片 (按人名命名)
│
└── AT426-BU-98000-r0p1-00rel0/   # ARM Cortex-M3 DesignStart 资源包
```

## 功能说明

### 1. 人脸识别 (PC 端)
- 使用 OpenCV + face_recognition 进行实时人脸检测与识别
- Tkinter 图形界面，支持手机号/密码登录
- 识别结果通过蓝牙串口发送到 FPGA

### 2. 蓝牙通信协议
| 指令 | 含义 |
|------|------|
| `open` | 识别成功，开门 |
| `notyou` | 检测到非本人人脸 |
| `warning` | 未知人脸，警告 |
| `user1` / `user2` / `user3` | 设置当前用户编号 |

### 3. FPGA 端控制
- **舵机**: 接收 `open` 后转动 90° 开门，3 秒后自动关闭
- **蜂鸣器**: 短鸣(开门) / 双响(非本人) / 长鸣(警告)
- **VGA 显示**: 实时显示系统状态 (READY / OPEN / WARNING / NOT YOU) 及当前用户名

## 硬件环境

- **FPGA**: Xilinx Arty A7 (ARM Cortex-M3 DesignStart)
- **蓝牙模块**: HC-05 / HC-06 (通过 AXI UARTLite 连接)
- **舵机**: SG90
- **VGA**: 640x480@60Hz
- **摄像头**: USB 摄像头 (PC 端使用)

## 软件依赖

### PC 端 (Python)
```bash
conda install pymysql pyserial opencv face-recognition numpy
```

### FPGA 端
- Vivado 2018.3+
- Keil MDK-ARM (Cortex-M3 编译)

## 使用方法

1. **初始化数据库**: 执行 `smart_door/database.sql` 创建用户表
2. **配置人脸**: 将人脸照片放入 `smart_door/known_faces/`，文件名为用户名 (如 `akr.jpg`)
3. **烧录 FPGA**: 在 Vivado 中打开 `ARM3.xpr`，生成比特流并烧录
4. **编译固件**: 在 Keil 中打开 `Keil_LED/LED_Blink.uvprojx`，编译并下载到 Cortex-M3
5. **启动 PC 程序**: 运行 `smart_door/face_door.py`，输入手机号登录
6. **连接蓝牙**: 在界面中选择 COM 口并连接
7. **开始识别**: 点击"启动人脸识别"，面对摄像头即可

## 数据库配置

修改 `face_door.py` 中的 `DB_CONFIG`:

```python
DB_CONFIG = {
    "host": "localhost",
    "user": "root",
    "password": "your_password",
    "database": "person",
    "charset": "utf8mb4"
}
```

