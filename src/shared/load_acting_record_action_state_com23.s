; Load the acting-record action state for COM_23.
; COM_23.P [0x9142,0x917A); 56 bytes in 2 game images.
; Use acting-record byte +$53 to index the existing resource table
; and update the action state and shared grid limit. Matched action
; and scene-grid routines use the same fields. Bounds remain unproven.

        org     $00ff9142

acting_record                  equ     $00ffc3ba
record_resource_table          equ     $00ffc6c4
action_state_a                 equ     $00ffc637
action_state_b                 equ     $00ffc639
action_state_c                 equ     $00ffc63a
grid_cell_limit                equ     $00ffc378

load_acting_record_action_state_com23:
        ; Load the selected acting-record action state.
        movea.l   acting_record.l,a1
        clr.w     d0
        move.b    $53(a1),d0
        mulu.w    #$16,d0
        movea.l   record_resource_table.l,a2
        move.b    $12(a2,d0.w),action_state_a.l
        move.b    $13(a2,d0.w),action_state_b.l
        move.w    #$4,action_state_c.l
        move.w    #$1,grid_cell_limit.l
        rts

load_acting_record_action_state_com23_end:
        ifne    load_acting_record_action_state_com23_end-load_acting_record_action_state_com23-$38
        fail    "load_acting_record_action_state_com23 size changed"
        endif
