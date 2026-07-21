#include "bsp_bluetooth.h"

static void delay(volatile unsigned int n)
{
    while (n--) __asm volatile("nop");
}

static void delay_us(volatile unsigned int us)
{
    volatile unsigned int i;
    for (i = 0; i < us * 5; i++)
        __asm volatile("nop");
}

/* ========== VGA ========== */
#define VGA_BASE    0x40700000
#define VGA_MODE    (*(volatile uint32_t *)(VGA_BASE + 0x00))
#define VGA_USER    (*(volatile uint32_t *)(VGA_BASE + 0x04))

#define VGA_READY     0x00
#define VGA_OPEN      0x01
#define VGA_WARNING   0x02
#define VGA_NOTYOU    0x03

/* user_code: 0=无, 1=AKR, 2=YFF, 3=LGT */

/* ========== 舵机 ========== */
#define SERVO_PIN   0x08

static void servo_pulse(unsigned int pulse_us)
{
    GPIO_DATA |= SERVO_PIN;
    delay_us(pulse_us);
    GPIO_DATA &= ~SERVO_PIN;
}

/* ========== 蜂鸣器音效 ========== */
#define BUZZER_PIN  0x04

static void buzzer_short(void)
{
    /* 短 "滴" — 开门成功 */
    GPIO_DATA |= BUZZER_PIN;
    delay(500000);
    GPIO_DATA &= ~BUZZER_PIN;
}

static void buzzer_long(void)
{
    /* 长鸣 — 警告 */
    GPIO_DATA |= BUZZER_PIN;
    delay(5000000);
    GPIO_DATA &= ~BUZZER_PIN;
}

static void buzzer_double(void)
{
    /* 双响 — 非本人 */
    GPIO_DATA |= BUZZER_PIN;
    delay(300000);
    GPIO_DATA &= ~BUZZER_PIN;
    delay(200000);
    GPIO_DATA |= BUZZER_PIN;
    delay(300000);
    GPIO_DATA &= ~BUZZER_PIN;
}

int main(void)
{
    char buf[16];
    int idx = 0;

    BT_init();
    GPIO_DATA = 0x01;
    VGA_MODE = VGA_READY;
    VGA_USER = 0;
    BT_send_String("BT Ready\r\n");

    for (;;)
    {
        if (UART_STAT_REG & (1u << 0))
        {
            char c = (char)(UART_RX_REG & 0xFF);

            if (c == '\r' || c == '\n')
            {
                buf[idx] = '\0';

                if (buf[0] == 'o' && buf[1] == 'p' && buf[2] == 'e' && buf[3] == 'n')
                {
                    BT_send_String("opened\r\n");
                    VGA_MODE = VGA_OPEN;

                    /* 短 "滴" 声 */
                    buzzer_short();

                    /* 舵机转到90度, 保持3秒 */
                    unsigned int t;
                    for (t = 0; t < 150; t++)
                    {
                        servo_pulse(1170);
                        delay_us(20000 - 1170);
                    }

                    GPIO_DATA = 0x0A;
                    delay(20000000);
                    GPIO_DATA = 0x01;

                    for (t = 0; t < 50; t++)
                    {
                        servo_pulse(500);
                        delay_us(20000 - 500);
                    }

                    VGA_MODE = VGA_READY;
                    BT_send_String("L16 on\r\n");
                }
                else if (buf[0] == 'w' && buf[1] == 'a' && buf[2] == 'r' &&
                         buf[3] == 'n' && buf[4] == 'i' && buf[5] == 'n' && buf[6] == 'g')
                {
                    BT_send_String("warning\r\n");
                    VGA_MODE = VGA_WARNING;

                    /* 长鸣 */
                    buzzer_long();

                    volatile unsigned int i;
                    for (i = 0; i < 15; i++)
                    {
                        GPIO_DATA = 0x07;
                        delay(1000000);
                        GPIO_DATA = 0x04;
                        delay(1000000);
                    }
                    GPIO_DATA = 0x01;
                    VGA_MODE = VGA_READY;
                }
                else if (buf[0] == 'n' && buf[1] == 'o' && buf[2] == 't' &&
                         buf[3] == 'y' && buf[4] == 'o' && buf[5] == 'u')
                {
                    BT_send_String("notyou\r\n");
                    VGA_MODE = VGA_NOTYOU;

                    /* 双响 */
                    buzzer_double();

                    volatile unsigned int i;
                    for (i = 0; i < 15; i++)
                    {
                        GPIO_DATA = 0x07;
                        delay(1000000);
                        GPIO_DATA = 0x04;
                        delay(1000000);
                    }
                    GPIO_DATA = 0x01;
                    VGA_MODE = VGA_READY;
                }
                else if (buf[0] == 'u' && buf[1] == 's' && buf[2] == 'e' && buf[3] == 'r')
                {
                    /* user1=AKR, user2=YFF, user3=LGT */
                    VGA_USER = buf[4] - '0';
                    BT_send_String("user set\r\n");
                }

                idx = 0;
            }
            else if (idx < 15)
            {
                buf[idx++] = c;
            }
        }
    }
}
