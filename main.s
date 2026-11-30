
.syntax unified
.cpu cortex-m4
.thumb


/* Define addresses*/
.equ RCC_ADD, 0x58000000
.equ AHB2_RCC_OFFSET, 0x04C
.equ GPIOB_MODE, 0x48000400 
.equ GPIOB_BSRR, GPIOB_MODE + 0x18

/* Main application code */
.section .text.main, "ax", %progbits
.balign 4

.global main
.type main, %function
.thumb_func

main:
    ldr r0, =RCC_ADD
    ldr r1, =AHB2_RCC_OFFSET
    ADD r2, r0,r1
    
    ldr r0, [r2]
    orr r0, r0, #0x02 /* Equivalent in C r0 |= 0x02;*/
    str r0, [r2]

    ldr r0, =GPIOB_MODE
    ldr r1, [r0]
    bic r1, r1, #(0x3 << 10) /*Clear bits 11 and 10 to 00 (0x3 = binary 11 shifted to bit 10)*/
    ORR r1, r1, #(0x1 << 10) /*Set bit 10 to 1 -> bits 11:10 become 01 (General purpose output)*/
    STR r1, [r0] 


    /* Turn PB5 HIGH */
    ldr r4, =GPIOB_BSRR

main_loop:

    movs r1, #0x20
    str r1, [r4]

    bl delay

    ldr r1, =0x00200000
    str r1,[r4]

    bl delay
    b main_loop

/* ============================================================
 * Software delay function
 * ============================================================ */

.type delay, %function
.thumb_func

delay:
    ldr r0, =1000000

delay_loop:
    subs r0, r0, #1
    bne delay_loop

    bx lr

.size delay, .-delay
.size main, .-main