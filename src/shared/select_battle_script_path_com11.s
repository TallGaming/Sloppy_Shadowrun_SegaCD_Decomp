; BTL_11.D at $210070 uses $07 to select a branch by the word at $FFC020.
; COM_11.P +$197A

        org     $00ff197a

battle_cursor           equ     $00ffc40c

select_battle_script_path_com11:
        movea.l battle_cursor.l,a0
        swap    d0
        move.w  (a0)+,d0
        movea.l d0,a2
        move.w  (a2),d1
        lsl.w   #2,d1                  ; Four bytes per script destination.
        move.l  (a0,d1.w),d2
        move.l  d2,battle_cursor.l
        rts
