; Use the low argument byte as the slot selector after calculating the resource address.
; COM_10.P +$1BB6

        org     $00ff1bb6

scene_resources         equ     $ffce8e
copy_slot               equ     $ff3474

copy_script_slot_resource:
        move.b  d0,d1
        lsr.w   #3,d0
        andi.l  #$1fff,d0
        movea.l scene_resources.l,a2
        adda.l  d0,a2
        move.b  d1,d0
        bra.w   copy_slot
