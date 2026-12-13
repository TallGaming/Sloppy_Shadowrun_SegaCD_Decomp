; Script slot $1B advances the scene cursor and returns the resource address in A2.
; COM_23.P +$1F58

        org     $00ff1f58

script_cursor           equ     $ffb90c
resource_base           equ     $42000

read_scene_resource_offset:
        movea.l script_cursor.l,a0
        move.w  (a0)+,d1
        andi.l  #$ffff,d1
        addi.l  #resource_base,d1
        movea.l d1,a2
        move.l  a0,script_cursor.l
        bra.w   .done

; Preserve all intervening code and data. Only the return belongs here.
        ds.b    23884
.done:
        rts
