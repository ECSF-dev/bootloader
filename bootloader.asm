[BITS 16]
[ORG 0x7C00]

MSG DB "Hello Bootloader", 0

start:
    MOV SI, MSG

PRINT_LOOP:
    LODSB
    OR AL, AL
    JZ DONE
    MOV AH, 0x0E
    INT 0x10
    JMP PRINT_LOOP
DONE:
    JMP $

TIMES 510 - ($ - $$) DB 0
DW 0xAA55
