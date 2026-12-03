/**
 * @file main.c
 * @author Otavio Augusto Binder
 * @date 2026-11-26
 * @brief Main function
 */

#define F_CPU 4000000UL
#include <avr/io.h>
#include <util/delay.h>
#include <avr/interrupt.h>

   typedef enum {
    RUNNING,
    REVERSE,
    BOUNCE,
    FILL_UP,
    FILL_UP_DOWN,
    CATCHING_UP,
    MEET_UP,
    EMPTY_DOWN,
} State;

volatile uint8_t button_state = 0;

ISR(PORTB_PORT_vect)
{
    if (PORTB.INTFLAGS & PIN2_bm)
    {
        button_state = 1;
        PORTB.INTFLAGS = PIN2_bm;
    }
}


int main(void)
 {
    PORTB.PIN2CTRL = PORT_PULLUPEN_bm | PORT_ISC_FALLING_gc; //button 
    PORTC.OUT = 0x00;
    PORTC.DIR = 0xFF;

    State current_state = RUNNING;
    sei(); //interrupt enable
    uint8_t pos = 0;
    uint8_t reverse_pos = 6;
    int8_t direction = 1;

    while (1) {
        if (button_state == 1) {
            button_state = 0;
            current_state++;
            if(current_state > EMPTY_DOWN) {
                current_state = RUNNING;
            }
        }
        if (current_state == RUNNING) {
            PORTC.OUT = (1 << pos);
            _delay_ms(250);
            pos += direction;
            if (pos == 8) {
                _delay_ms(500);
                PORTC.OUT = 0x00;
                pos = 0;
            }
        }

        if(current_state == REVERSE) {
            PORTC.OUT = (1 << (reverse_pos-1));
            _delay_ms(250);
            reverse_pos -= direction;
            if (reverse_pos == 0) {
                _delay_ms(500);
                PORTC.OUT = 0x00;
                reverse_pos = 6;
            }
        }
        if (current_state == BOUNCE) {
            PORTC.OUT = (1 << pos);
            _delay_ms(250);
            pos += direction;
            if (pos == 0 || pos == 7) {
                direction = -direction;
            }
        }
        if (current_state == FILL_UP) {
            PORTC.OUT = 0x00;
            _delay_ms(500);
            for (uint8_t i = 0; i < 8; i++) {
                PORTC.OUT = (1 << (i+1)) - 1;
                _delay_ms(250);
            }
        }
        if (current_state == FILL_UP_DOWN) {
            PORTC.OUT = 0x00;
            _delay_ms(500);
            for (uint8_t i = 0; i < 8; i++) {
                PORTC.OUT = (1 << (i+1)) - 1;
                _delay_ms(250);
            }
            for (uint8_t i = 0; i < 8; i++) {
                PORTC.OUT = 0xFF >> (i+1);
                _delay_ms(250);
            }
        }
        if (current_state == CATCHING_UP) {
            PORTC.OUT = 0x00;
            _delay_ms(500);
            for (uint8_t i = 0; i < 8; i++) {
                PORTC.OUT = (1 << (i+1)) - 1;
                _delay_ms(250);
            }
            for (uint8_t i = 0; i < 8; i++) {
                PORTC.OUT = 0xFF << i;
                _delay_ms(250);
            }
        }
        if (current_state == MEET_UP) {
            PORTC.OUT = 0x00;
            _delay_ms(500);
            uint8_t left = 8;
            for (uint8_t right = 0; right < 4; right++) {
                PORTC.OUT = (1 << (right+1)) - 1;
                PORTC.OUT |= 0xFF << (left-1);
                left--;
                _delay_ms(250);
            }
            for (uint8_t right = 4; right > 0; right--) {
                PORTC.OUT = (1 << (right-1)) - 1;
                PORTC.OUT |= 0xFF << (left+1);
                left++;
                _delay_ms(250);
            }

        }
        if (current_state == EMPTY_DOWN) {
            PORTC.OUT = 0xFF;
            _delay_ms(500);
            for (uint8_t i = 0; i < 8; i++) {
                PORTC.OUT = 0xFF >> (i+1);
                _delay_ms(250);
            }
        }
    }  
}