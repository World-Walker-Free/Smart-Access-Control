/* System initialization for Cortex-M3 on Artix-7 */

#include <stdint.h>

#define __XTAL         (50000000UL)
#define __SYSTEM_CLOCK (__XTAL / 2)

uint32_t SystemCoreClock = __SYSTEM_CLOCK;

void SystemCoreClockUpdate(void)
{
    SystemCoreClock = __SYSTEM_CLOCK;
}

void SystemInit(void)
{
    SystemCoreClock = __SYSTEM_CLOCK;
}
