; Shadowrun Sega CD -- prepare record grid cursor state com23 5674.
;
; Reference COM_23.P [0x5674,0x5688), 20 bytes.
; All 2 game occurrences have mapped direct callers and call
; the matched propagate_record_grid_range_com23 game-grid routine. Grid bounds remain unproven.

        org     $00ff5674

action_state_73c               equ     $00ffc73c
prepare_record_grid_cursors    equ     $00ff5862
propagate_record_grid_range    equ     $00ff55ae

prepare_record_grid_cursor_state_com23_5674:
        ; Set the action-grid state and prepare its record cursors.
        bsr.w   prepare_record_grid_cursors
        addq.w  #1,d1
        move.w  #1,action_state_73c.l
        bsr.w   propagate_record_grid_range
        rts

prepare_record_grid_cursor_state_com23_5674_end:
        ifne    prepare_record_grid_cursor_state_com23_5674_end-$00ff5688
        fail    "prepare_record_grid_cursor_state_com23_5674 size changed"
        endif
