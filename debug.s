.syntax unified
.cpu cortex-m4
.thumb

.section .text.Debug_Print, "ax", %progbits

.global Debug_Print
.type Debug_Print, %function
.thumb_func

/* Input:
 *   R0 = address of null-terminated string
 *
 * Semihosting:
 *   R0 = SYS_WRITE0 (0x04)
 *   R1 = address of string
 */
Debug_Print:
    mov r1, r0
    movs r0, #4
    bkpt #0xAB
    bx lr

.size Debug_Print, .-Debug_Print
