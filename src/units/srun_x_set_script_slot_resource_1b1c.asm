; Decode the resource offset and read two slot parameters from the script.
; SRUN_X.P +$1B1C. Opcode $0C uses the pointer at +$16F2.

        org     $00ff1b1c

slot_resources             equ     $00ffce8e
script_cursor              equ     $00ffc40c
set_slot_resource          equ     $00ff2d80

srun_x_set_script_slot_resource_1b1c:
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
