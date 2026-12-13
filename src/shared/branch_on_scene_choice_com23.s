; Use the split destination if the scene choice word is nonzero.
; COM_23.P +$2A34

        org     $00ff2a34

script_cursor           equ     $ffb90c
choice                  equ     $ffc3a6

branch_on_scene_choice_com23:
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
