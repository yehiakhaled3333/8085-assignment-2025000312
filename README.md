# 8085 Assembly Assignment — GNUSim8085

- **Name:** Yehia Khaled Mohamed
- **Student ID:** 2025000312
- **Section:** Section 1

## Files

- `q1_add_carry.asm` — Q1: adds `[2500H] + [2501H]`, sum → `2502H`, carry (`00H`/`01H`) → `2503H`. Uses HL as a memory pointer and `ACI` to turn the carry flag into a byte.
- `q2_complement.asm` — Q2: 1's complement of `[2500H]` → `2501H` (`XRI 0FFH`), 2's complement → `2502H` (`00H - X`).
- `q3_even_odd.asm` — Q3: counts the odd elements with `RRC` (bit 0 → CY); even count = N − odd count. Even → `2600H`, odd → `2601H`.

## Verified Test Cases

| Question | Inputs | Outputs |
|---|---|---|
| Q1 Case 1 | 2500H = 25H, 2501H = 14H | 2502H = 39H, 2503H = 00H |
| Q1 Case 2 | 2500H = 95H, 2501H = 8BH | 2502H = 20H, 2503H = 01H |
| Q2 Case 1 | 2500H = 5AH | 2501H = A5H, 2502H = A6H |
| Q2 Case 2 | 2500H = 0FH | 2501H = F0H, 2502H = F1H |
| Q3 | 2500H = 06H; 2501H–2506H = 12H, 07H, 24H, 0FH, 00H, 2AH | 2600H = 04H, 2601H = 02H |

## Running in GNUSim8085

1. Open the file (load address `4200h`).
2. Set the inputs from the **Memory** panel (the address box is decimal: `2500H` = `9472`), then click **Update Memory**.
3. Press **F9**, then view the results in the **Memory** tab (start `2500h` or `2600h`).
