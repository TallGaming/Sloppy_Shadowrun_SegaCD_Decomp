; COM_68.P [0B3E,0B7A): consume one address/length-pair descriptor.
; Write D6 for each byte count, with two 8000 words between the runs.
; Caller 0B00 selects the local 21AC24/21AC2C descriptors and D6,
; uses this as a subroutine, then falls through for the second axis.
; Producer 9B3C derives these descriptors from record cells 41/42,
; position words 0A/0E and scroll words 21AB9E/21ABA0; 9C0E snapshots
; them on the selection continuation reviewed with 9E92.
; Game ownership inferred from this local record/selection/display flow;
; exact field meanings, supplier and runtime unknown. Helpers preserved.
        org $FF0B3E
border_run:
        move.w (a1)+,d5
        bsr.w $FF0F14
        clr.w d7
        move.b (a1)+,d7
        subq.w #1,d7
        bmi.b .middle
.first:
        move.w d6,($C00000).l
        dbra d7,.first
.middle:
        move.w #$8000,($C00000).l
        move.w #$8000,($C00000).l
        clr.w d7
        move.b (a1)+,d7
        subq.w #1,d7
        bmi.b .done
.second:
        move.w d6,($C00000).l
        dbra d7,.second
.done:
        rts
        ifne *-$FF0B7A
        fail "COM_68 border run end mismatch"
        endif
