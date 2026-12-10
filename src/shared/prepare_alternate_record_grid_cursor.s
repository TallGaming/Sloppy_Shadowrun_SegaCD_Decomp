; Prepare the alternate selected-record grid cursor.
; COM_42.P [0x5AE6,0x5AFA); 20 bytes in 6 game images.
; Call the existing grid setup, set the shared cursor mode to one, and
; call the grid cursor helper. The matched selected-record grid path
; uses the same helpers and cursor state.

        org     $00ff5ae6

grid_cursor_state              equ     $00ffc7d6
prepare_grid_area              equ     $00ff5cd4
prepare_grid_cursor            equ     $00ff5a20

prepare_alternate_record_grid_cursor:
        ; Prepare the alternate record-grid cursor.
        bsr.w     prepare_grid_area
        addq.w    #$1,d1
        move.w    #$1,grid_cursor_state.l
        bsr.w     prepare_grid_cursor
        rts

prepare_alternate_record_grid_cursor_end:
        ifne    prepare_alternate_record_grid_cursor_end-prepare_alternate_record_grid_cursor-$14
        fail    "prepare_alternate_record_grid_cursor size changed"
        endif
