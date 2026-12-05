.syntax unified
.cpu cortex-m4
.thumb

.section .text.main, "ax", %progbits

.global main
.global HardFault_Handler
.type HardFault_Handler, %function
.type main, %function
.thumb_func

main:

    bl led_init


main_loop:
//    ldr r0, = test_message
  //  bl Debug_Print

 //   bl led_on
  //  bl delay

  //  bl led_off
    

    ldr r1, [r0]

    CMP r1, #0
    BNE else_branch

    mov r3, #0
    bl led_on
    b end_if


else_branch:
    MOV r3, #1
    bl led_off

end_if:

    b main_loop



/* ============================================================
 * Software delay function
 * ============================================================ */

.type delay, %function
.thumb_func

delay:
    ldr r6, =500000

delay_loop:
    subs r6, r6, #1
    bne delay_loop

    bx lr

.size delay, .-delay


HardFault_Handler:
    bkpt #0
    .Lhardfault_loop:
         b .Lhardfault_loop

.size HardFault_Handler, . - HardFault_Handler


.section .rodata
welcome_message:
    .asciz "Hello from STM32WB55 Assembly!\n"

test_message:
    .asciz "Bababababrewr\n"


