; Use the low byte of shifted D1 to select a 32-byte resource. D0 selects the slot.
; SRUN_M.PRG +$33C2. Opcode $74 uses the pointer at +$1EB0.

        org     $00ff33c2

slot_resources             equ     $00ffce8e
load_slot                  equ     $00ff5dca

srun_m_copy_indexed_display_slot_33c2:
        movea.l   slot_resources.l,a2
        andi.w    #$ff,d1
        lsl.w     #$5,d1
        adda.w    d1,a2
        bra.w     load_slot
