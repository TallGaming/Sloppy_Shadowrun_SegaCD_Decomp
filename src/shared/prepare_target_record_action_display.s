; Prepare the target record action display.
; COM_42.P [0x6D74,0x6DB6); 66 bytes in 6 overlays.
; The primary entry selects the target record and field selector two.
; The internal entry at +$6D7E also accepts A1 and D0 from branches at
; +$6D2A and +$6D38 in every copy. Clear display offsets, call the
; existing record and field helpers, and display the current action value.
; The matched action result display uses these same records and helpers.

        org     $00ff6d74

target_action_record           equ     $00ffc4c0
action_result                  equ     $00ffc4d0
display_group_offset           equ     $00ffc542
display_group_index            equ     $00ffc544
prepare_record_display         equ     $00ff6ee4
display_selected_field         equ     $00ff6f28
display_action_value           equ     $00ff6fac

prepare_target_record_action_display:
        ; Select the target record and its field selector.
        movea.l   target_action_record.l,a1
        move.w    #$2,d0
prepare_target_record_action_display_prepare_selected_record_entry:
        ; Internal entry: A1 and D0 are supplied by the calling branch.
        clr.w     display_group_offset.l
        clr.w     display_group_index.l
        ; Prepare the record, display its fields and show the action result.
        movem.l   d0,-(a7)
        bsr.w     prepare_record_display
        movem.l   (a7)+,d0
        bsr.w     display_selected_field
        move.w    #$14,display_group_offset.l
        move.w    #$4,d0
        bsr.w     display_selected_field
        move.w    action_result.l,d0
        bsr.w     display_action_value
        rts

prepare_target_record_action_display_end:
        ifne    prepare_target_record_action_display_end-prepare_target_record_action_display-$42
        fail    "prepare_target_record_action_display size changed"
        endif
