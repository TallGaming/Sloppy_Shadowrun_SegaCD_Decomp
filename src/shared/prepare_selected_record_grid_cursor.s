; Prepare the selected-record scene-grid cursor.
; COM_42.P [0x59FC,0x5A20); 36 bytes in 6 game images.
; Call the existing grid setup, pass record byte +$7F to the value
; helper, clear the shared cursor word, and call the grid cursor helper.
; The matched selected-record scene-grid routine calls this function.

        org     $00ff59fc

grid_cursor_state              equ     $00ffc7d6
prepare_grid_area              equ     $00ff5cd4
lookup_record_grid_value       equ     $00ff724e
prepare_grid_cursor            equ     $00ff5a20

prepare_selected_record_grid_cursor:
        ; Prepare the selected record grid and cursor.
        bsr.w     prepare_grid_area
        clr.w     d0
        move.b    $7f(a1),d0
        bsr.w     lookup_record_grid_value
        movea.l   d0,a4
        move.w    #$ffff,d6
        addq.w    #$1,d1
        move.w    #$0,grid_cursor_state.l
        bsr.w     prepare_grid_cursor
        rts

prepare_selected_record_grid_cursor_end:
        ifne    prepare_selected_record_grid_cursor_end-prepare_selected_record_grid_cursor-$24
        fail    "prepare_selected_record_grid_cursor size changed"
        endif
