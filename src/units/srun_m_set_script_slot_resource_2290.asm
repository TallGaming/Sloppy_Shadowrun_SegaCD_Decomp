; Decode the resource offset and read two slot parameters from the script.
; SRUN_M.PRG +$2290. Opcode $0C uses the pointer at +$1D10.

        org     $00ff2290

slot_resources             equ     $00ffce8e
script_cursor              equ     $00ffc40c
set_slot_resource          equ     $00ff5c1c

srun_m_set_script_slot_resource_2290:
        move.b    d0,d1
        lsr.w     #$3,d0
        andi.l    #$1fff,d0
        movea.l   slot_resources.l,a2
        adda.l    d0,a2
        move.b    d1,d0
        movea.l   script_cursor.l,a0
        move.b    (a0)+,d1
        move.b    (a0)+,d2
        move.l    a0,script_cursor.l
        bra.w     set_slot_resource
