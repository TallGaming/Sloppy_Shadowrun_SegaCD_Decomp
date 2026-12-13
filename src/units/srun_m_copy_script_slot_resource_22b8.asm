; Use the packed offset and slot to load the scene resource.
; SRUN_M.PRG +$22B8. Opcode $0B uses the pointer at +$1D0C.

        org     $00ff22b8

slot_resources             equ     $00ffce8e
load_slot                  equ     $00ff5dca

srun_m_copy_script_slot_resource_22b8:
        move.b    d0,d1
        lsr.w     #$3,d0
        andi.l    #$1fff,d0
        movea.l   slot_resources.l,a2
        adda.l    d0,a2
        move.b    d1,d0
        bra.w     load_slot
