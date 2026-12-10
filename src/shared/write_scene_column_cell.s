; Write a scene-grid column cell.
; COM_23.P [0x4506,0x4526); 32 bytes in 8 game images.
; Use the caller-provided cell index and tile table to copy four words
; to the scene output buffer. Matched scene-grid preparation calls this
; helper. Index and buffer bounds remain unproven.

        org     $00ff4506

write_scene_column_cell:
        ; Locate and write the four cell words.
        andi.w    #$7ff,d0
        lsl.w     #$3,d0
        move.w    (a3,d0.w),$0(a2)
        move.w    $2(a3,d0.w),$2(a2)
        move.w    $4(a3,d0.w),$3c(a2)
        move.w    $6(a3,d0.w),$3e(a2)
        rts

write_scene_column_cell_end:
        ifne    write_scene_column_cell_end-write_scene_column_cell-$20
        fail    "write_scene_column_cell size changed"
        endif
