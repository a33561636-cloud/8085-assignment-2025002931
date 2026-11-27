; Name           : Aya yasser selim
; Student ID     : 2025002931
; Section        : S5
; Question       : Q3 - Count Even and Odd Numbers


LDA 2500H                ;A = array length N from 2500H
MOV B, A                 ;B = loop counter N
LXI H, 2501H             ;HL points to the first array element
MVI C, 00H               ;C = even counter, start at 0
MVI D, 00H               ;D = odd counter, start at 0

LOOP: MOV A, M           ;A = current array element
ANI 01H                  ;keep only the LSB 0 = even, 1 = odd
JZ EVEN                  ;if result is zero, number is even
INR D                    ;otherwise number is odd, so D = D + 1

JMP NEXT                 ;go to the next element

EVEN: INR C              ;even number found, so C = C + 1

NEXT: INX H              ;move HL to the next element
DCR B                    ;decrement the loop counter
JNZ LOOP                 ;repeat until all N elements are checked

MOV A, C                 ;A = even count
STA 2600H                ;store even count at 2600H
MOV A, D                 ;A = odd count
STA 2601H                ;store odd count at 2601H

HLT                      ;end of program
