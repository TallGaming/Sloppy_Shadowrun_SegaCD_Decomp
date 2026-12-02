; COM_68.P [8A48,8A8C), table A498 entries 8..11.
; Register callback 8A90, initialize a record and its local payload,
; publish pool selector 21ABD8, and assign its cell only when empty.
; Increment local record count and publish its ID through 9250.
; Related setup 9210 uses unconditional cell assignment instead.
; The record/selector/cell lifecycle supports inferred game ownership;
; field/helper/supplier meanings and runtime unknown. Helpers preserved.
        org $FF8A48
setup_empty_cell_record:
        lea ($FF8A90).l,a1
        bsr.w $FF3E1C
        movea.l a1,a0
        bsr.w $FF46B0
        move.w #$A3C0,$6(a0)
        move.w #$100,$22(a0)
        move.l #$FF9EEE,$34(a0)
        movea.l a0,a1
        bsr.w $FF67D8
        move.w d0,($21ABD8).l
        bsr.w $FF5196
        addq.w #1,($21AC10).l
        bsr.w $FF9250
        bsr.w $FF412E
        rts
        ifne *-$FF8A8C
        fail "COM_68 empty cell record setup end mismatch"
        endif
