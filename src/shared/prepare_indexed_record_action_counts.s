; Prepare indexed action counts from the acting record.
; COM_42.P [0x9F90,0x9FC2); 50 bytes in 6 overlays.
; Use the index at $FFC722 to select a byte starting at acting-record
; +$5E. Publish that byte, four and their sum at $FFC4DC, $FFC4DE and
; $FFC4DA. The matched action task consumes these counts. Record and
; index bounds remain unproven.

        org     $00ff9f90

acting_record                  equ     $00ffc4ba
record_field_index             equ     $00ffc722
first_action_count             equ     $00ffc4dc
second_action_count            equ     $00ffc4de
total_action_count             equ     $00ffc4da

prepare_indexed_record_action_counts:
        ; Select the indexed acting-record byte.
        movea.l   acting_record.l,a1
        adda.l    #$5e,a1
        move.w    record_field_index.l,d1
        clr.w     d0
        move.b    (a1,d1.w),d0
        move.w    #$4,d1
        ; Publish the two counts and their sum.
        move.w    d0,first_action_count.l
        move.w    d1,second_action_count.l
        add.w     d1,d0
        move.w    d0,total_action_count.l
        rts

prepare_indexed_record_action_counts_end:
        ifne    prepare_indexed_record_action_counts_end-prepare_indexed_record_action_counts-$32
        fail    "prepare_indexed_record_action_counts size changed"
        endif
