; Name: Yehia Khaled Mohamed
; Student ID: 2025000312
; Section: Section 1
; Question: Q3 - Count Even and Odd Numbers
;
; Method:
;   RRC moves bit 0 (LSB) into the carry flag: CY = 1 -> odd, CY = 0 -> even.
;   Only the odd numbers are counted; even count = N - odd count.

        LXI H, 2500H    ; HL points to N
        MOV C, M        ; C = N (loop counter)
        MOV B, M        ; B = N (kept to calculate the even count)
        MVI E, 00H      ; E = odd counter
        MOV A, C        ; A = N
        CPI 00H         ; compare N with 00H
        JZ STORE        ; N = 0 -> nothing to count

LOOP:   INX H           ; HL -> next element
        MOV A, M        ; A = element
        RRC             ; bit 0 -> CY
        JNC SKIP        ; CY = 0 -> even, do not count it
        INR E           ; CY = 1 -> odd count + 1
SKIP:   DCR C           ; one element finished
        JNZ LOOP        ; repeat until C = 0

STORE:  MOV A, B        ; A = N
        SUB E           ; A = N - odd = even count
        STA 2600H       ; [2600H] = even count
        MOV A, E        ; A = odd count
        STA 2601H       ; [2601H] = odd count
        HLT             ; end of program
