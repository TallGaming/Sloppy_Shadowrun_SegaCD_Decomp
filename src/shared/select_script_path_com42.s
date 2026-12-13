; Use the active index to choose an inline script pointer from the argument position.
; COM_42.P +$25D8

        org     $00ff25d8

script_cursor           equ     $ffba0c
active_index            equ     $ffc3dc
path_indices            equ     $ffc440

select_script_path_com42:
        movea.l script_cursor.l,a0
        subq.l  #2,a0
        move.w  active_index.l,d0
        lsl.w   #1,d0
        lea     path_indices.l,a1
        move.w  (a1,d0.w),d1
        lsl.w   #2,d1
        move.l  (a0,d1.w),d2
        move.l  d2,script_cursor.l
        rts
