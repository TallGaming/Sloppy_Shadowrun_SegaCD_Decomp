; Prepare action display fields with a selected value.
; COM_23.P [0x6998,0x6A0A); 114 bytes in 2 overlays.
; The primary entry supplies selector eight and value $FFC3E4. The
; internal entry at +$69A2 accepts D0/D1 from branches at +$6986
; and +$6994 in every copy. Prepare acting and target records for
; display, then pass the saved value and field selectors to existing
; helpers. The COM_42 action display path is matched.

        org     $00ff6998

action_display_value           equ     $00ffc3e4
acting_record                  equ     $00ffc3ba
target_record                  equ     $00ffc3c0
display_group_offset           equ     $00ffc442
display_group_index            equ     $00ffc444
prepare_record_display         equ     $00ff6a86
display_selected_field         equ     $00ff6aca
display_action_value           equ     $00ff6b4e

prepare_action_display_with_value_com23:
        ; Select the primary field and action display value.
        move.w    #$8,d0
        move.w    action_display_value.l,d1
prepare_action_display_with_value_com23_prepare_selected_display_entry:
        ; Internal entry: D0 and D1 are supplied by the calling branch.
        movem.l   d0,-(a7)
        movem.l   d1,-(a7)
        ; Prepare acting and target record display fields.
        clr.w     display_group_offset.l
        clr.w     display_group_index.l
        movea.l   acting_record.l,a1
        bsr.w     prepare_record_display
        move.w    #$d,d0
        bsr.w     display_selected_field
        movea.l   target_record.l,a1
        bsr.w     prepare_record_display
        move.w    #$3,d0
        bsr.w     display_selected_field
        ; Display the saved value and selected fields.
        movem.l   (a7)+,d0
        clr.w     display_group_offset.l
        move.w    #$1,display_group_index.l
        bsr.w     display_action_value
        movem.l   (a7)+,d0
        bsr.w     display_selected_field
        move.w    #$9,d0
        bsr.w     display_selected_field
        move.w    #$a,d0
        bsr.w     display_selected_field
        rts

prepare_action_display_with_value_com23_end:
        ifne    prepare_action_display_with_value_com23_end-prepare_action_display_with_value_com23-$72
        fail    "prepare_action_display_with_value_com23 size changed"
        endif
