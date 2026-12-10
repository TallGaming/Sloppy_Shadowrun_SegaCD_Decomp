; Write a scene-grid row cell.
; COM_23.P [0x4600,0x4620); 32 bytes in 8 game images.
; Use the caller-provided cell index and tile table to copy four words
; to the scene output buffer. Matched scene-grid preparation calls this
; helper. Index and buffer bounds remain unproven.

        org     $00ff4600

write_scene_row_cell:
        ; Locate and write the four cell words.
        andi.w    #$7ff,d0
        lsl.w     #$3,d0
        move.w    (a3,d0.w),$0(a2)
        move.w    $2(a3,d0.w),$54(a2)
        move.w    $4(a3,d0.w),$2(a2)
        move.w    $6(a3,d0.w),$56(a2)
        rts

write_scene_row_cell_end:
        ifne    write_scene_row_cell_end-write_scene_row_cell-$20
        fail    "write_scene_row_cell size changed"
        endif
