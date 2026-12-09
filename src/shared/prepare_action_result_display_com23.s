; Prepare action result display fields for COM_23 and COM_24.
; COM_23.P [0x6A0A,0x6A82); 120 bytes in 2 overlays.
; Pass target and acting records at $FFC3C0/$FFC3BA to the existing
; record and field display helpers. Set successive display groups and
; pass $FFC3E2 to the value helper. The matched COM_42 version uses
; the same record and action display path. Helper effects are unproven.

        org     $00ff6a0a

acting_record                  equ     $00ffc3ba
target_record                  equ     $00ffc3c0
action_display_value           equ     $00ffc3e2
display_group_offset           equ     $00ffc442
display_group_index            equ     $00ffc444
prepare_record_display         equ     $00ff6a86
display_selected_field         equ     $00ff6aca
display_action_value           equ     $00ff6b4e

prepare_action_result_display_com23:
        ; Prepare and display fields for each action record.
        clr.w     display_group_offset.l
        clr.w     display_group_index.l
        movea.l   target_record.l,a1
        bsr.w     prepare_record_display
        move.w    #$d,d0
        bsr.w     display_selected_field
        movea.l   acting_record.l,a1
        bsr.w     prepare_record_display
        move.w    #$3,d0
        bsr.w     display_selected_field
        ; Select the next display groups and publish the action value.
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

prepare_action_result_display_com23_end:
        ifne    prepare_action_result_display_com23_end-prepare_action_result_display_com23-$78
        fail    "prepare_action_result_display_com23 size changed"
        endif
