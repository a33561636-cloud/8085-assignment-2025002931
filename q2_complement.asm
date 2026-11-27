; Name            : Aya yasser selim
; Student ID      : 2025002931
; Section         : S5
; Question        : Q2 - 1's and 2's Complement

LDA 2500H         ;A = the number from 2500H
CMA               ;A = 1's complement invert all bits
STA 2501H         ;store 1's complement at 2501H
INR A             ;A = A + 1, which gives the 2's complement
STA 2502H         ;store 2's complement at 2502H

HLT               ;end of program
