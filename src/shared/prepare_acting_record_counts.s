; Prepare action counts from the acting record.
; COM_42.P [0xA07C,0xA0A2); 38 bytes in six overlays.
; Publish acting-record byte +$45, four, and their sum for the action
; path. Record bounds remain unproven.

        org     $00ffa07c

acting_record                  equ     $00ffc4ba
first_action_count             equ     $00ffc4dc
second_action_count            equ     $00ffc4de
total_action_count             equ     $00ffc4da

prepare_acting_record_counts:
        ; Read the record field and set the second count.
        movea.l   acting_record.l,a1
        clr.w     d0
        move.b    $45(a1),d0
        move.w    #$4,d1
        ; Publish both counts and their sum.
        move.w    d0,first_action_count.l
        move.w    d1,second_action_count.l
        add.w     d1,d0
        move.w    d0,total_action_count.l
        rts

prepare_acting_record_counts_end:
        ifne    prepare_acting_record_counts_end-prepare_acting_record_counts-$26
        fail    "prepare_acting_record_counts size changed"
        endif
