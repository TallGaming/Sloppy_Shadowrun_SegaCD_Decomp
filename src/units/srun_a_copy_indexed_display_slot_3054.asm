; Use the low byte of shifted D1 to select a 32-byte resource. D0 selects the slot.
; SRUN_A.P +$3054. Opcode $74 uses the pointer at +$1B42.

        org     $00ff3054

slot_resources             equ     $00ffce8e
load_slot                  equ     $00ff47bc

srun_a_copy_indexed_display_slot_3054:
        movea.l   slot_resources.l,a2
        andi.w    #$ff,d1
        lsl.w     #$5,d1
        adda.w    d1,a2
        bra.w     load_slot
