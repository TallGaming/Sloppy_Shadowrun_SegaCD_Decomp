; Look up a selected record action adjustment.
; COM_42.P [0x99A2,0x99DE); 60 bytes in 6 overlays.
; Scan four bytes at record A1+$58 for the low byte of D1. If found,
; multiply that byte by 22 and return table byte +$12 in D1; otherwise
; clear D1. The matched action-value calculation calls this routine.
; Record and table bounds are unproven.

        org     $00ff99a2

record_adjustment_table        equ     $00ffc76a

lookup_record_action_adjustment:
        ; Preserve registers and search the record keys.
        movem.l   d2-d3/a2,-(a7)
        move.w    #$3,d3
        move.w    #$58,d2
lookup_record_action_adjustment_next_record_key:
        cmp.b     (a1,d2.w),d1
        beq.b     lookup_record_action_adjustment_matched_key
        addq.w    #$1,d2
        dbra      d3,lookup_record_action_adjustment_next_record_key
        clr.w     d1
        movem.l   (a7)+,d2-d3/a2
        rts
lookup_record_action_adjustment_matched_key:
        ; Return the indexed action adjustment.
        clr.w     d3
        move.b    (a1,d2.w),d3
        movea.l   record_adjustment_table.l,a2
        mulu.w    #$16,d3
        clr.w     d1
        move.b    $12(a2,d3.w),d1
        movem.l   (a7)+,d2-d3/a2
        rts

lookup_record_action_adjustment_end:
        ifne    lookup_record_action_adjustment_end-lookup_record_action_adjustment-$3c
        fail    "lookup_record_action_adjustment size changed"
        endif
