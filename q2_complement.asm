; Name: Yehia Khaled Mohamed
; Student ID: 2025000312
; Section: Section 1
; Question: Q2 - 1's and 2's Complement
;
; Method:
;   1's complement: XOR with FFH flips every bit.
;   2's complement: 00H - X (the same as 1's complement + 1).

        LDA 2500H       ; A = X  [2500H]
        MOV B, A        ; B = X (saved for the subtraction)
        XRI 0FFH        ; A = X XOR FFH = 1's complement
        STA 2501H       ; [2501H] = 1's complement
        MVI A, 00H      ; A = 00H
        SUB B           ; A = 00H - X = 2's complement
        STA 2502H       ; [2502H] = 2's complement
        HLT             ; end of program
