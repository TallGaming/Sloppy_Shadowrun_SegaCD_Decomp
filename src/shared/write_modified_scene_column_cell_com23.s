; Write a modified scene-grid column cell.
; COM_23.P [0x4526,0x4560); 58 bytes in 2 game images.
; Use the caller-provided cell index and tile table to read four words.
; Call the existing word helper for each value, then write the values
; to the scene output buffer. Index and buffer bounds remain unproven.

        org     $00ff4526

modify_scene_tile_word         equ     $00ff5dd2

write_modified_scene_column_cell_com23:
        ; Prepare the indexed cell and its flags.
        move.w    d0,d5
        andi.w    #$7ff,d0
        lsl.w     #$3,d0
        move.w    (a3,d0.w),d1
        ; Read and modify the cell words.
        bsr.w     modify_scene_tile_word
        move.w    d1,$0(a2)
        move.w    $2(a3,d0.w),d1
        bsr.w     modify_scene_tile_word
        move.w    d1,$2(a2)
        move.w    $4(a3,d0.w),d1
        bsr.w     modify_scene_tile_word
        move.w    d1,$3c(a2)
        move.w    $6(a3,d0.w),d1
        bsr.w     modify_scene_tile_word
        move.w    d1,$3e(a2)
        rts

write_modified_scene_column_cell_com23_end:
        ifne    write_modified_scene_column_cell_com23_end-write_modified_scene_column_cell_com23-$3a
        fail    "write_modified_scene_column_cell_com23 size changed"
        endif
