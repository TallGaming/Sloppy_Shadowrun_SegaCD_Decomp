; Load script display slots two and three from the same descriptor.
; Shadowrun script and record logic. Runtime bounds remain unverified.

        org     $00ff42b2

script_descriptor   equ     $00ff4302
copy_display_slot   equ     $00ff2f2e

srun_x_load_script_slot_pair_42b2:
        ; Use the same base for the second slot.
        lea.l   script_descriptor.l,a2
        move.b  #2,d0
        bsr.w   copy_display_slot
        lea.l   script_descriptor.l,a2
        move.b  #3,d0
        bra.w   copy_display_slot
