#include <stdlib.h>
#include <stdio.h>

int main() {
    const char *commands[] = {
        "avr-as main.asm -o main.o",
        "avr-ld main.o -o main.elf",
        "avr-objcopy -O ihex main.elf main.hex",
        "sudo avrdude -p m328p -c arduino -P /dev/ttyUSB0 -b 57600 -U flash:w:main.hex"
    };
    system("clear");
    for (int i = 0; i < 4; i++) {
        int ret = system(commands[i]);
        printf("comand number = %d\n", i + 1);
        if (ret != 0) {
            printf("Ошибка на шаге %d: %s\n", i+1, commands[i]);
            return 1;
        }
    }

    printf("Все шаги успешно выполнены!\n");
    return 0;
}
