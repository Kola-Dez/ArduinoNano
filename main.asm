.equ ADMUX_IO, 0x07  ; ADMUX в IO-номерации
.equ ADCSRA_IO, 0x06  ; ADCSRA в IO-номерации

.org 0x0000
rjmp main

main:
    ; Настройка ADC
    ldi r16, 0x40       ; REFS0 = 1, выбор AVCC
    out ADMUX_IO, r16

    ldi r16, 0x87       ; ADEN = 1, ADPS2:0 = 111 (делитель 128)
    out ADCSRA_IO, r16

read_adc:
    sbi ADCSRA_IO, 6    ; Запуск ADC (ADSC)
wait_adc:
    sbis ADCSRA_IO, 6   ; Ждём пока ADSC сбросится
    rjmp wait_adc

    in r16, 0x00        ; Чтение ADCL
    in r17, 0x01        ; Чтение ADCH

    rjmp read_adc       ; Бесконечный цикл
