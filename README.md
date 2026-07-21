# 智能门禁系统 (Smart Door Access Control)

基于 Xilinx Arty A7 FPGA (ARM Cortex-M3) + 人脸识别 + 蓝牙通信的智能门禁系统。

## 系统架构

```
┌─────────────────────────────────────────────────────────────┐
│                        PC 端 (Python)                       │
│  ┌──────────┐  ┌──────────┐  ┌──────────────┐              │
│  │ Tkinter  │  │ OpenCV + │  │   MySQL      │              │
│  │   GUI    │  │ face_rec │  │  (用户数据库)  │              │
│  └────┬─────┘  └────┬─────┘  └──────────────┘              │
│       └──────┬───────┘                                      │
│              │ 串口 (115200 baud)                            │
└──────────────┼──────────────────────────────────────────────┘
               │ 蓝牙 (HC-05/HC-06)
┌──────────────┼──────────────────────────────────────────────┐
│              ▼          FPGA (Arty A7-100T)                 │
│  ┌─────────────────────────────────────────────────────┐   │
│  │              AXI Interconnect (1→3)                  │   │
│  │    ┌──────────┬──────────────┬──────────────┐       │   │
│  │    ▼          ▼              ▼              │       │   │
│  │ ┌──────┐ ┌──────────┐ ┌──────────────┐     │       │   │
│  │ │ GPIO │ │ UARTLite │ │ VGA Text Top │     │       │   │
│  │ │4-bit │ │ (蓝牙)   │ │  (自定义IP)   │     │       │   │
│  │ └──┬───┘ └──────────┘ └──────┬───────┘     │       │   │
│  │    │                         │              │       │   │
│  │    │        ┌────────────────┘              │       │   │
│  │    │        │                              │       │   │
│  └────┼────────┼──────────────────────────────┘       │   │
│       │        │                                      │   │
│  ┌────┴───┐  ┌─┴────────┐  ┌──────────┐             │   │
│  │舵机+LED│  │蜂鸣器     │  │VGA 显示器│             │   │
│  │+蜂鸣器 │  │          │  │          │             │   │
│  └────────┘  └──────────┘  └──────────┘             │   │
└──────────────────────────────────────────────────────┘   │
```

---

## 硬件设计

### FPGA 资源

| 项目 | 参数 |
|------|------|
| 器件 | Xilinx xc7a100tcsg324-1 (Arty A7-100T) |
| 开发工具 | Vivado 2019.2 |
| 系统时钟 | 100 MHz (板载) → 50 MHz (PLL) |
| CPU | ARM Cortex-M3 (DesignStart) |
| ITCM | 64 KB |

### Block Design 概览

```
                    ┌──────────────┐
   100MHz clk ─────→│  clk_wiz_0   │──→ 50MHz HCLK
                    │  (PLL/MMCM)  │
                    └──────────────┘
                           │
                    ┌──────┴──────┐
                    │ Cortex-M3   │
                    │   AXI3 IF   │
                    └──────┬──────┘
                           │
                    ┌──────┴──────┐
                    │ AXI Crossbar│ (AXI3 → AXI4-Lite 协议转换)
                    │  1 Slave    │
                    │  3 Masters  │
                    └──┬────┬───┬─┘
                       │    │   │
          ┌────────────┘    │   └────────────┐
          ▼                 ▼                 ▼
   ┌─────────────┐  ┌─────────────┐  ┌──────────────────┐
   │ AXI GPIO    │  │ AXI UARTLite│  │ VGA Text Top     │
   │ 4-bit out   │  │ 115200 baud │  │ (自定义 AXI-Lite) │
   │ 0x4000_0000 │  │ 0x4060_0000 │  │ 0x4070_0000      │
   └──────┬──────┘  └──────┬──────┘  └────────┬─────────┘
          │                │                   │
          ▼                ▼                   ▼
     GPIO_0[3:0]      UART_0 RX/TX       VGA 640×480
     (舵机/蜂鸣器/LED)   (蓝牙模块)        (VGA 显示器)
```

![image-20260721215824781](C:\Users\akr\AppData\Roaming\Typora\typora-user-images\image-20260721215824781.png)

### AXI 外设地址映射

| 地址范围 | 外设 | 说明 |
|----------|------|------|
| `0x4000_0000` | AXI GPIO | 4-bit 输出 (舵机、蜂鸣器、LED) |
| `0x4060_0000` | AXI UARTLite | 蓝牙串口 (115200, 8N1) |
| `0x4070_0000` | VGA Text Top | VGA 显示控制 (mode + user_code) |

![image-20260721215841615](C:\Users\akr\AppData\Roaming\Typora\typora-user-images\image-20260721215841615.png)

### 引脚分配

![image-20260721215956865](C:\Users\akr\AppData\Roaming\Typora\typora-user-images\image-20260721215956865.png)

![image-20260721220023334](C:\Users\akr\AppData\Roaming\Typora\typora-user-images\image-20260721220023334.png)

| 信号 | 引脚 | 方向 | 说明 |
|------|------|------|------|
| `clk_in1_0` | E3 | I | 100 MHz 系统时钟 |
| `ext_reset_in_0` | C12 | I | 复位按键 (低有效) |
| `SWCLKTCK_0` | D18 | I | SWD 时钟 |
| `swd_io_0` | C17 | IO | SWD 数据 (三态) |
| `UART_0_rxd` | F16 | I | 蓝牙 RX |
| `UART_0_txd` | D14 | O | 蓝牙 TX |
| `GPIO_0[0]` | K15 | O | 舵机 PWM |
| `GPIO_0[1]` | H17 | O | LED 指示灯 |
| `GPIO_0[2]` | K1 | O | 蜂鸣器 |
| `GPIO_0[3]` | H4 | O | 备用 |
| `vga_r_0[3:0]` | A3,B3,C4,A4 | O | VGA 红色 (4-bit) |
| `vga_g_0[3:0]` | C5,A5,B6,A6 | O | VGA 绿色 (4-bit) |
| `vga_b_0[3:0]` | B7,C7,D7,D8 | O | VGA 蓝色 (4-bit) |
| `vga_hs_0` | B11 | O | VGA 行同步 |
| `vga_vs_0` | B12 | O | VGA 场同步 |

### GPIO 寄存器定义 (C 端)

```c
#define GPIO_BASE       0x40000000
#define GPIO_DATA       (*(volatile uint32_t *)(GPIO_BASE + 0x00))
#define GPIO_TRI        (*(volatile uint32_t *)(GPIO_BASE + 0x04))

// GPIO[0] = 舵机 PWM    GPIO[1] = LED
// GPIO[2] = 蜂鸣器      GPIO[3] = 备用
```

---

## 自定义 IP: VGA Text Top

### 功能

VGA 640×480@60Hz 文字显示 IP，通过 AXI-Lite 接口接收控制命令，在 VGA 上显示系统状态和用户名。

![image-20260721220114719](C:\Users\akr\AppData\Roaming\Typora\typora-user-images\image-20260721220114719.png)![image-20260721220125919](C:\Users\akr\AppData\Roaming\Typora\typora-user-images\image-20260721220125919.png)![image-20260721220136404](C:\Users\akr\AppData\Roaming\Typora\typora-user-images\image-20260721220136404.png)

### 寄存器

| 偏移 | 名称 | 读/写 | 说明 |
|------|------|-------|------|
| `0x00` | mode | R/W | 系统状态: `0`=READY, `1`=OPEN, `2`=WARNING, `3`=NOT YOU |
| `0x04` | user_code | R/W | 用户编号: `0`=无, `1`=AKR, `2`=YFF, `3`=LGT |

### VGA 显示效果

| mode | 背景色 | 中心文字 | 含义 |
|------|--------|----------|------|
| 0 (READY) | 蓝色 | READY | 系统就绪 |
| 1 (OPEN) | 绿色 | OPEN | 识别成功 |
| 2 (WARNING) | 红色 | WARNING | 未知人脸 |

### 实现细节

- 字符显示: 内置 5×7 字体 ROM，支持 21 个字符 (R/E/A/D/Y/O/P/N/W/I/G/T/U/S/!/K/F/L/C + 空格)
- 刷新方式: 逐像素扫描，50 MHz 像素时钟
- 颜色深度: 4-bit RGB (共 4096 色)

---

## 固件 (Keil MDK)

### 项目结构

```
Keil_LED/
├── main.c              # 主程序: 蓝牙指令解析、舵机、蜂鸣器控制
├── bsp_bluetooth/
│   ├── bsp_bluetooth.c # UART 收发驱动
│   └── bsp_bluetooth.h # 寄存器定义 + API 声明
├── system_init.c       # Cortex-M3 系统初始化
├── startup.s           # Cortex-M3 启动汇编
├── scatter.sct         # Keil 链接脚本 (ITCM 映射)
└── LED_Blink.uvprojx   # Keil 工程文件
```

### 指令协议

固件通过 UART 接收 PC 端发来的文本指令：

| 指令 | 动作 | VGA 显示 |
|------|------|----------|
| `open` | 舵机转 90° 开门 3 秒后复位，短"滴"声 | OPEN |
| `warning` | LED 闪烁 15 次，长鸣 | WARNING! |
| `user{N}` | 设置 VGA 用户名编号 (N=1/2/3) | 显示对应用户名 |

### 舵机控制

- PWM 周期: 20 ms (50 Hz)
- 开门位置: 1170 μs 脉宽 (~90°)
- 关门位置: 500 μs 脉宽 (~0°)

---

## PC 端软件 (Python)

### 功能

1. **用户登录**: 手机号 + 密码验证 (MySQL)
2. **人脸识别**: 实时检测 + 识别已授权人脸
3. **蓝牙通信**: 识别结果发送到 FPGA
4. **GUI 界面**: Tkinter 图形界面

![image-20260721220404738](C:\Users\akr\AppData\Roaming\Typora\typora-user-images\image-20260721220404738.png)

### 依赖

```bash
conda install pymysql pyserial opencv face-recognition numpy
```

### 文件说明

| 文件 | 说明 |
|------|------|
| `face_door.py` | 主程序 (GUI + 人脸识别 + 蓝牙) |
| `database.sql` | MySQL 数据库建表 + 示例数据 |
| `known_faces/` | 已知人脸图片目录 (文件名=人名) |

### 数据库

MySQL `person` 数据库:

```sql
CREATE TABLE users (
  id       INT AUTO_INCREMENT PRIMARY KEY,
  phone    VARCHAR(20) NOT NULL UNIQUE,
  password VARCHAR(100) NOT NULL,
  name     VARCHAR(50) DEFAULT ''
);
```

修改 `face_door.py` 中的 `DB_CONFIG` 配置数据库连接:

```python
DB_CONFIG = {
    "host": "localhost",
    "user": "root",
    "password": "your_password",
    "database": "person",
    "charset": "utf8mb4"
}
```

### 添加人脸

将人脸照片放入 `smart_door/known_faces/` 目录，文件名即为用户名:

```
known_faces/
├── akr.jpg    # 匹配数据库 name='akr'
├── yff.jpg    # 匹配数据库 name='yff'
└── lgt.jpg    # 匹配数据库 name='lgt'
```

---

## 使用方法

### 1. 烧录 FPGA

1. 打开 Vivado 2019.2，加载 `ARM3.xpr`
2. Generate Bitstream
3. Open Hardware Manager → Program Device

### 2. 编译固件

1. 打开 Keil MDK，加载 `Keil_LED/LED_Blink.uvprojx`
2. Build Project
3. 通过 SWD 下载到 Cortex-M3

### 3. 初始化数据库

```bash
mysql -u root -p < smart_door/database.sql
```

### 4. 启动 PC 程序

```bash
cd smart_door
python face_door.py
```

1. 输入手机号和密码登录
2. 实现蓝牙设备和电脑配对
3. 选择 COM 口，点击"连接" (蓝牙)
4. 点击"启动人脸识别"
5. 面对摄像头，系统自动识别并控制门禁

---

## 项目结构

```
ARM4/
├── ARM3.xpr                     # Vivado 工程文件
├── ARM3.srcs/
│   ├── sources_1/bd/design_1/   # Block Design (SoC)
│   ├── sources_1/new/           # 自定义 Verilog IP
│   │   ├── vga_text_top.v      # VGA 文字显示 (AXI-Lite)
│   │   └── swdio_tri_buffer.v  # SWD 三态缓冲
│   └── constrs_1/new/bro.xdc   # 引脚约束
│
├── Keil_LED/                    # Cortex-M3 固件
│   ├── main.c                  # 主程序
│   ├── bsp_bluetooth/          # 蓝牙驱动
│   └── *.uvprojx               # Keil 工程
│
├── smart_door/                  # PC 端人脸识别
│   ├── face_door.py            # 主程序
│   ├── database.sql            # 数据库脚本
│   └── known_faces/            # 人脸图片
│
├── AT426-BU-98000-r0p1-00rel0/ # ARM Cortex-M3 DesignStart 资源
│
└── images/                      # (建议创建) 项目截图
    ├── system_overview.png
    ├── block_design.png
    ├── vga_demo.png
    ├── gui_screenshot.png
    └── pin_assignments.png
```

---

## 硬件成果图

![image-20260721220507587](C:\Users\akr\AppData\Roaming\Typora\typora-user-images\image-20260721220507587.png)



---

## 软件依赖

| 组件 | 工具 | 版本 |
|------|------|------|
| FPGA 综合 | Vivado | 2019.2 |
| 固件编译 | Keil MDK-ARM | 5.x |
| PC 软件 | Python | 3.7+ |
| 人脸识别 | face_recognition | - |
| GUI | tkinter | 内置 |
| 数据库 | MySQL | 5.7+ |
| 串口通信 | pyserial | - |
