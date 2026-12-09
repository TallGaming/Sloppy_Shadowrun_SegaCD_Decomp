; Prepare action counts from the acting record.
; COM_42.P [0x9CF2,0x9D26); 52 bytes in 6 overlays.
; Use the action kind at $FFC548 to index a PC-relative byte table.
; The table byte selects an acting-record field beginning at +$4C.
; Publish that byte, record byte +$6E and their sum at $FFC4DC,
; $FFC4DE and $FFC4DA. The matched action task consumes these counts.
; Record and table bounds remain unproven.

        org     $00ff9cf2

acting_record                  equ     $00ffc4ba
action_kind                    equ     $00ffc548
first_action_count             equ     $00ffc4dc
second_action_count            equ     $00ffc4de
total_action_count             equ     $00ffc4da
action_index_table             equ     $00ff9d26

prepare_record_action_counts:
        ; Select the record field using the action-kind table.
        movea.l   acting_record.l,a1
        move.w    action_kind.l,d0
        clr.w     d1
        move.b    action_index_table(pc,d0.w),d1
        clr.w     d0
        move.b    $4c(a1,d1.w),d0
        clr.w     d1
        move.b    $6e(a1),d1
        ; Publish the two counts and their sum.
        move.w    d0,first_action_count.l
        move.w    d1,second_action_count.l
        add.w     d1,d0
        move.w    d0,total_action_count.l
        rts

prepare_record_action_counts_end:
        ifne    prepare_record_action_counts_end-prepare_record_action_counts-$34
        fail    "prepare_record_action_counts size changed"
        endif
