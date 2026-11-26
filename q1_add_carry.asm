; Name: Yehia Khaled Mohamed
; Student ID: 2025000312
; Section: Section 1
; Question: Q1 - 8-Bit Addition with Carry
;
; Method:
;   HL is used as a memory pointer (2500H -> 2503H).
;   The carry is produced with ACI: 00H + 00H + CY gives 00H or 01H.

        LXI H, 2500H    ; HL points to the first number
        MOV A, M        ; A = first number  [2500H]
        INX H           ; HL = 2501H
        ADD M           ; A = A + [2501H], CY = carry out of bit 7
        INX H           ; HL = 2502H (INX does not change any flag)
        MOV M, A        ; [2502H] = 8-bit sum
        MVI A, 00H      ; A = 00H (MVI keeps CY unchanged)
        ACI 00H         ; A = 00H + 00H + CY -> 00H or 01H
        INX H           ; HL = 2503H
        MOV M, A        ; [2503H] = carry
        HLT             ; end of program
