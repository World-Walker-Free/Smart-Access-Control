// Flash Device Description for Cortex-M3 ITCM (RAM-based)
#include "FlashOS.H"

struct FlashDevice const FlashDevice = {
   FLASH_DRV_VERS,
   "Cortex-M3 ITCM 64KB",
   ONCHIP,
   0x00000000,
   0x00010000,
   1024,
   0,
   0xFF,
   100,
   100,
   0x00010000, 0x00000000,
   SECTOR_END
};
