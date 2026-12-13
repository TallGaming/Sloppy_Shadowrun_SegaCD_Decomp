; Stop this script slice and return through the existing handler.
; SRUN_M.PRG +$3138. Indexed pointer at +$1E34.

        org     $00ff3138

script_cursor              equ     $00ffc40c
stop_fetch                 equ     $00ffc415
finish_slice               equ     $00ff5186

srun_m_stop_scene_slice_3138:
        subq.l    #$2,script_cursor.l
        move.b    #$ff,stop_fetch.l
        bra.w     finish_slice
