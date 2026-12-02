; COM_68.P [9E92,9ECA): validate the current record-grid cell.
; Preserved helper 9ECA addresses the word via record bytes 41/42,
; width 21ABA2 and base FFCFB6. Reject an empty low byte, a high
; byte outside 1..63, or the captured selector at 21ABE2.
; On success publish the new selector at 21ABE4 and clear carry;
; otherwise set carry. Caller 9B24 resumes its record continuation
; only when selection succeeds (or its alternate input path applies).
; The selected-record flow connects to maintained 5A8A context capture.
; Ownership is inferred; field meanings, supplier and runtime unknown.
; Helper and caller bytes remain preserved. Explicit widths retain encoding.
        org $FF9E92
validate_cell_selection:
        bsr.w $FF9ECA
        move.w (a1),d0
        andi.w #$FF,d0
        beq.b .reject
        move.w (a1),d0
        lsr.w #8,d0
        tst.w d0
        beq.b .reject
        cmpi.w #$40,d0
        bcc.b .reject
        andi.w #$3F,d0
        cmp.w ($21ABE2).l,d0
        beq.b .reject
        move.w d0,($21ABE4).l
        andi.w #$FFFE,sr
        rts
.reject:
        ori.w #1,sr
        rts
        ifne *-$FF9ECA
        fail "COM_68 selection validation end mismatch"
        endif
