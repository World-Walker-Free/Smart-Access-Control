#ifndef _BSP_BLUETOOTH_H_
#define _BSP_BLUETOOTH_H_

#include <stdint.h>

/*
 * AXI UARTLite (PG142) 寄存器, 来源: design_1.hwh
 *
 * 0x00 : RX FIFO  (只读)
 * 0x04 : TX FIFO  (只写)
 * 0x08 : Status   (只读)
 *   bit 0 = RX FIFO Valid Data  (1=有数据)
 *   bit 2 = TX FIFO Empty       (1=空, 可以写)
 *   bit 3 = TX FIFO Full        (1=满)
 */
#define UART_BASE       0x40600000
#define UART_RX_REG     (*(volatile uint32_t *)(UART_BASE + 0x00))
#define UART_TX_REG     (*(volatile uint32_t *)(UART_BASE + 0x04))
#define UART_STAT_REG   (*(volatile uint32_t *)(UART_BASE + 0x08))

#define GPIO_BASE       0x40000000
#define GPIO_DATA       (*(volatile uint32_t *)(GPIO_BASE + 0x00))
#define GPIO_TRI        (*(volatile uint32_t *)(GPIO_BASE + 0x04))

void BT_init(void);
void BT_send_Char(char ch);
void BT_send_String(const char *str);

#endif
