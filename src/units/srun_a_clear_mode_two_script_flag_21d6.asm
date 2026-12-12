; SRUN_A.P +$21D6 | 1 mapped copy.
; Mode two in the state pointer resolver selects this script word.
; Join the flag handler after its default word selection.

        org     $00ff21d6

clear_selected_bit       equ     $00ff21ec
mode_two_flags           equ     $00ffbd96

clear_mode_two_script_flag:
        lea.l   mode_two_flags.l,a2
        bra.b   clear_selected_bit
