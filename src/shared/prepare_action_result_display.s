; Prepare display fields for the selected action records.
; COM_42.P [0x6E68,0x6EE0); 120 bytes in 6 overlays.
; The action dispatcher publishes record pointers at $FFC4BA/$FFC4C0.
; This routine passes both records and fixed field selectors to existing
; display helpers, changing $FFC542/$FFC544 between groups. It also
; passes $FFC4E2 to another helper. Helper effects are not established.

        org     $00ff6e68

display_group_offset         equ     $00ffc542
display_group_index          equ     $00ffc544
target_action_record         equ     $00ffc4c0
acting_record                equ     $00ffc4ba
action_display_value         equ     $00ffc4e2
prepare_record_display       equ     $00ff6ee4
display_selected_field       equ     $00ff6f28
display_action_value         equ     $00ff6fac

prepare_action_result_display:
        ; Prepare and display fields for each action record.
        clr.w     display_group_offset.l
        clr.w     display_group_index.l
        movea.l   target_action_record.l,a1
        bsr.w     prepare_record_display
        move.w    #$d,d0
        bsr.w     display_selected_field
        movea.l   acting_record.l,a1
        bsr.w     prepare_record_display
        move.w    #$3,d0
        bsr.w     display_selected_field
        ; Select successive display groups and publish the action value.
        clr.w     display_group_offset.l
        move.w    #$1,display_group_index.l
        move.w    #$6,d0
        bsr.w     display_selected_field
        clr.w     display_group_offset.l
        move.w    #$2,display_group_index.l
        move.w    action_display_value.l,d0
        bsr.w     display_action_value
        move.w    #$8,d0
        bsr.w     display_selected_field
        move.w    #$9,d0
        bsr.w     display_selected_field
        move.w    #$b,d0
        bsr.w     display_selected_field
        rts

prepare_action_result_display_end:
        ifne    prepare_action_result_display_end-prepare_action_result_display-$78
        fail    "prepare_action_result_display size changed"
        endif
