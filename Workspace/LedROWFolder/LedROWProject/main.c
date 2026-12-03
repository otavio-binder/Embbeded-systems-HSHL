/**
 * @file main.c
 * @author Otavio Augusto Binder
 * @date 2026-11-26
 * @brief Main function
 */
#define F_CPU 4000000UL
#include <avr/io.h>
#include <util/delay.h>



int main(void)
 {
    PORTB.PIN2CTRL = PORT_PULLUPEN_bm;
    PORTC.OUT = 0x00;
    PORTC.DIR = 0xFF;

    uint8_t pos = 0;
    int8_t direction = 1;
    while (1) {
        PORTC.OUT = (1 << pos);
        _delay_ms(250);
        pos += direction;
        if (pos == 0 || pos == 6) {
            direction = -direction;
        }
    }
 }