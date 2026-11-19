#include <avr/io.h>
.section .text
.global main

main:
    ldi r16, PIN3_bm
    out VPORTB_DIR, r16 ; PB3 as output
loop:
    sts PORTB_OUTTGL, r16 ; Toggle LED0
    nop ; Short delay
    nop
    nop
    nop
    rjmp loop
    .end