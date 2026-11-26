#include <avr/io.h>
 .section .text
 .global main

main:
    ldi r16, PORT_PULLUPEN_bm
    sts PORTB_PIN2CTRL, r16

    ldi r16, 0x03
    out VPORTB_OUT, r16
    out VPORTC_OUT, r16
    out VPORTD_DIR, r16  
    out VPORTC_DIR, r16

loop:
    ldi r16, 0x00
    sbic VPORTB_IN, 2
    ldi r16, 0x03
    out VPORTB_OUT, r16
    out VPORTC_OUT, r16
    rjmp loop 
    .end