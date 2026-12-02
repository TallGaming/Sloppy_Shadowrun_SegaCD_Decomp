; COM_68.P [A4D4,A52A), A498 table entries 2 and 4.
; Restore a record using maintained 46B0, override its cell coordinates
; from FFBFE4/5, initialize local payload, refresh position helpers and
; conditionally assign the grid cell. Set count to one and publish ID.
; Callback 926A stores FFBFE4/5 from the selected record when byte 40=0.
; This saved-cell/record lifecycle supports inferred game ownership;
; precise meanings, supplier and runtime unknown. Helpers preserved.
        org $FFA4D4
setup_record_at_saved_cell:
        lea ($FF8A90).l,a1
        bsr.w $FF3E1C
        movea.l a1,a0
        bsr.w $FF46B0
        move.b ($FFBFE4).l,$41(a0)
        move.b ($FFBFE5).l,$42(a0)
        move.w #$A3C0,$6(a0)
        move.w #$100,$22(a0)
        move.l #$FF9EEE,$34(a0)
        bsr.w $FF51D8
        bsr.w $FF52D8
        bsr.w $FF5302
        bsr.w $FF5196
        move.w #1,($21AC10).l
        bsr.w $FF9250
        bsr.w $FF412E
        rts
        ifne *-$FFA52A
        fail "COM_68 saved cell setup end mismatch"
        endif
