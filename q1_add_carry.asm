; Name          : Aya yasser selim
; Student ID    : 2025002931
; Section       : S5
; Question      : Q1 - 8-Bit Addition with Carry

LDA 2500H                ;A = first number from 2500H
MOV B, A                 ;save first number in B
LDA 2501H                ;A = second number from 2501H
ADD B                    ;A = A + B sets carry flag if overflow
STA 2502H                ;store the 8-bit sum at 2502H
JNC NO_CARRY             ;if carry flag = 0, jump to NO_CARRY
MVI A, 01H               ;carry occurred, so A = 01H

JMP STORE_CARRY          ;skip the no-carry case

NO_CARRY: MVI A, 00H     ;no carry, so A = 00H

STORE_CARRY: STA 2503H   ;store carry status at 2503H
HLT                      ;end of program