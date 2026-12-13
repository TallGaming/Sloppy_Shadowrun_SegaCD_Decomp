; Decode the packed resource offset and pass two script bytes to the slot setup.
; COM_10.P +$1B8E

        org     $00ff1b8e

script_cursor           equ     $ffc40c
scene_resources         equ     $ffce8e
setup_slot              equ     $ff32c6

set_script_slot_resource:
        move.b  d0,d1
        lsr.w   #3,d0
        andi.l  #$1fff,d0
        movea.l scene_resources.l,a2
        adda.l  d0,a2
        move.b  d1,d0
        movea.l script_cursor.l,a0
        move.b  (a0)+,d1
        move.b  (a0)+,d2
        move.l  a0,script_cursor.l
        bra.w   setup_slot
