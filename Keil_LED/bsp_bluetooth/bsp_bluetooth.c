#include "bsp_bluetooth.h"

void BT_init(void)
{
    GPIO_TRI = 0x00;
    GPIO_DATA = 0x00;
}

void BT_send_Char(char ch)
{
    while (!(UART_STAT_REG & (1u << 2)));
    UART_TX_REG = (uint32_t)ch;
}

void BT_send_String(const char *str)
{
    while (str && *str) {
        BT_send_Char(*str++);
    }
}
