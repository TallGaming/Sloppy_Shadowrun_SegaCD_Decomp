; Prepare action display fields with two caller-provided values.
; COM_42.P [0x6DF6,0x6E68); 114 bytes in 6 overlays.
; The main entry loads D0=8 and D1 from $FFC4E4. The alternate entry
; at +$6E00 receives D0/D1 from mapped branches at +$6DE4 and +$6DF2.
; Both entries save the two values, process the selected action records
; and pass field selectors to existing display helpers. Helper effects,
; record bounds and the alternate caller inputs remain unproven.

        org     $00ff6df6

action_value                   equ     $00ffc4e4
display_group_offset           equ     $00ffc542
display_group_index            equ     $00ffc544
acting_record                  equ     $00ffc4ba
target_action_record           equ     $00ffc4c0
prepare_record_display         equ     $00ff6ee4
display_selected_field         equ     $00ff6f28
display_action_value           equ     $00ff6fac

prepare_action_display_with_values:
        ; Load the main entry values.
        move.w    #$8,d0
        move.w    action_value.l,d1
prepare_action_display_with_values_alternate_entry:
        ; Mapped alternate entry: save the caller-supplied D0 and D1.
        movem.l   d0,-(a7)
        movem.l   d1,-(a7)
        clr.w     display_group_offset.l
        clr.w     display_group_index.l
        ; Prepare the two action records for display.
        movea.l   acting_record.l,a1
        bsr.w     prepare_record_display
        move.w    #$d,d0
        bsr.w     display_selected_field
        movea.l   target_action_record.l,a1
        bsr.w     prepare_record_display
        move.w    #$3,d0
        bsr.w     display_selected_field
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

prepare_action_display_with_values_end:
        ifne    prepare_action_display_with_values_end-prepare_action_display_with_values-$72
        fail    "prepare_action_display_with_values size changed"
        endif
