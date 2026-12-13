; Decode the packed resource offset and pass two script bytes to the slot setup.
; COM_42.P +$1DF8

        org     $00ff1df8

script_cursor           equ     $ffba0c
scene_resources         equ     $ffc6cc
setup_slot              equ     $ff3f8c

set_script_slot_resource_com42:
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
