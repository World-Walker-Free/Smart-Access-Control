// Flash Programming Functions for Cortex-M3 ITCM (RAM-based)
#include "FlashOS.H"

int Init(unsigned long adr, unsigned long clk, unsigned long fnc) {
    return 0;
}

int UnInit(unsigned long fnc) {
    return 0;
}

int EraseChip(void) {
    return 0;
}

int EraseSector(unsigned long adr) {
    return 0;
}

int ProgramPage(unsigned long adr, unsigned long sz, unsigned char *buf) {
    unsigned long *dst = (unsigned long *)adr;
    unsigned long *src = (unsigned long *)buf;
    unsigned long i;
    for (i = 0; i < (sz + 3) / 4; i++) {
        dst[i] = src[i];
    }
    return 0;
}
