; Extract the resource offset and preserve the low argument byte for the slot handler.
; COM_42.P +$1E20

        org     $00ff1e20

scene_resources         equ     $ffc6cc
copy_slot               equ     $ff4152

copy_scene_slot_com42:
        move.b  d0,d1
        lsr.w   #3,d0
        andi.l  #$1fff,d0
        movea.l scene_resources.l,a2
        adda.l  d0,a2
        move.b  d1,d0
        bra.w   copy_slot
