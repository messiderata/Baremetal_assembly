.syntax unified
.cpu cortex-m4
.thumb

.section .text.led_init, "ax", %progbits
.section .text.led_on, "ax", %progbits


.global led_init
.global led_on
.global led_off

.type led_init, %function
.type led_on, %function
.type led_off, %function


.thumb_func



.equ RCC_BASE_ADD, 0x58000000
.equ RCC_AHB2_OFF_ADD, 0x04C
.equ RCC_AHB2ENR, (RCC_BASE_ADD + RCC_AHB2_OFF_ADD)

.equ GPIOB_MODE, 0x48000400 
.equ GPIOB_BSRR, GPIOB_MODE + 0x18

.equ GPIOD_MODE, 0x48000C00 

.equ GPIOD_PUPDR, (0x48000C00 + 0x0C)
.equ GPIOD_IDR, (0x48000C00 + 0x10)




led_init:

    ldr r0, = RCC_AHB2ENR
    ldr r1, [r0];
    orr r1,r1, #10
    str r1,[r0]

    ldr r0, =GPIOB_MODE
    ldr r1, [r0]
    bic r1, r1, #(0x03 << 10) /*Clear bits 11 and 10 to 00 (0x3 = binary 11 shifted to bit 10)*/
    ORR r1, r1, #(0x01 << 10) /*Set bit 10 to 1 -> bits 11:10 become 01 (General purpose output)*/
    STR r1, [r0] 

    ldr r0, = GPIOD_MODE
    ldr r1, [r0]
    bic r1,r1, #3
    STR r1, [r0] 

    ldr r0, = GPIOD_PUPDR
    ldr r1, [r0]
    ORR r1, r1, #(0x01 << 00)
    STR r1, [r0]

    ldr r0, = GPIOD_IDR


    bx lr


led_on:
        /* Turn PB5 HIGH */
    ldr r11, =GPIOB_BSRR
    movs r12, #0x20
    str r12, [r11]
    ldr r6, [r11]

    bx lr

led_off:
    /* Turn PB5 OFF */
    ldr r11, =GPIOB_BSRR
    movs r12, (1<<21)
    str r12, [r11]

    bx lr


.size led_init, .-led_init
.size led_on, .-led_on
.size led_off, .-led_off


