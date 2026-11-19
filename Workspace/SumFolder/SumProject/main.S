#include <avr/io.h>
 .equ SUM, 0x4000 ; a byte in SRAM
 .section .text
 .global main
main:
    ldi r16, 0x25 ; E205
    ldi r17, 0x34 ; E314
    ldi r18, 0x31 ; E321
    add r16, r17 ; 0F01
    add r16, r18 ; 0F02
    ldi r17, 11 ; E01B
    add r16, r17 ; 0F01
    sts SUM, r16 ; 9300 4000 (two words)
here:
    rjmp here ; CFFF
    .end