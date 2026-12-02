; COM_68.P [9210,9250), local twelve-entry record setup dispatch.
; Allocate callback 926A, initialize record words/payload, derive pool
; selector into 21ABD8, assign its grid cell, increment local count,
; and publish record ID through preserved 9250.
; Maintained 5A8A later captures 21ABD8; 517C provides cell assignment.
; Game ownership inferred from this selected-record/cell lifecycle.
; Callback, payload and helper bodies preserved; meanings/runtime unknown.
        org $FF9210
selected_record_setup:
        lea ($FF926A).l,a1
        bsr.w $FF3E1C
        movea.l a1,a0
        bsr.w $FF46B0
        move.w #$A3C0,$6(a0)
        move.w #$100,$22(a0)
        move.l #$FF9EEE,$34(a0)
        movea.l a0,a1
        bsr.w $FF67D8
        move.w d0,($21ABD8).l
        bsr.w $FF517C
        addq.w #1,($21AC10).l
        bsr.w $FF9250
        rts
        ifne *-$FF9250
        fail "COM_68 selected record setup end mismatch"
        endif
