#define F_CPU 4000000UL
#include <avr/io.h>
#include <util/delay.h>


int main(void){

    PORTB.PIN2CTRL = PORT_PULLUPEN_bm;
    PORTB.OUTSET = PIN3_bm; // Set PB3 high to turn off the LED
    PORTB.DIRSET = PIN3_bm; // Set PB3 as output
    bool buttonWasPressed = false;

while (1) {
    bool buttonIsPressed = !(PORTB.IN & PIN2_bm);

    if (buttonIsPressed != buttonWasPressed) {
        _delay_ms(20); // debounce
        buttonIsPressed = !(PORTB.IN & PIN2_bm);

        if (buttonIsPressed != buttonWasPressed) {
            buttonWasPressed = buttonIsPressed;
            if (buttonWasPressed) {
                PORTB.OUTTGL = PIN3_bm;
            }
        }
    }
}
    return 0;
}
