; Shadowrun Sega CD -- SRUN_A.P helper-derived runtime flag at +0x6D52
;
; The input word at $FFCFF4 is passed to preserved helper +0xB8EC. This
; routine then tests byte $21AB0C and writes 0 or 1 to word $FFC020. The
; field meanings and the helper's effects remain unknown. Its only direct
; caller is +0x6CD8 in an executable block not covered by a Ghidra body range;
; game-specific ownership is inferred from the local state path. Runtime
; reachability remains unobserved.
        org     $00ff6d52

runtime_input_word equ $00ffcff4
runtime_test_helper equ $00ffb8ec
runtime_state_byte equ $0021ab0c
runtime_flag_word equ $00ffc020

srun_a_derived_runtime_flag_6d52:
        move.w  runtime_input_word.l,d0
        bsr.w   runtime_test_helper
        tst.b   runtime_state_byte.l
        bne.s   runtime_flag_set
        clr.w   runtime_flag_word.l
        rts
runtime_flag_set:
        move.w  #$0001,runtime_flag_word.l
        rts

srun_a_derived_runtime_flag_6d52_end:
        ifne    srun_a_derived_runtime_flag_6d52_end-$00ff6d76
        fail    "SRUN_A derived runtime flag size/layout changed"
        endif
