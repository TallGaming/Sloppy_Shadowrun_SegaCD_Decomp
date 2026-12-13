; Use the split destination if the scene choice word is nonzero.
; COM_42.P +$27D6

        org     $00ff27d6

script_cursor           equ     $ffba0c
choice                  equ     $ffc4a6

branch_on_scene_choice:
        movea.l script_cursor.l,a0
        swap    d0
        move.w  (a0)+,d0
        tst.w   choice.l
        bne.b   .take
        move.l  a0,script_cursor.l
        rts
.take:
        move.l  d0,script_cursor.l
        rts
