; COM_68.P [7A6A,7B74), 266 bytes.
; Draw overlay-specific selected-record panel fields and indexed labels.
; Callers 6D84/6E3A/6E8A are the selected-list lifecycle; 6E4C also calls
; maintained selection setup 7652 and input handler 76FA. Selector FFCED8
; indexes 23E801; record values at 21AB04..12 choose labels and numbers.
; Draw four consecutive values and three optional values, using a special
; preserved empty-value helper for FF. Local label table 7BCA and category
; table A674 support inferred game ownership. Drawing helpers/data preserved;
; supplier and runtime unknown. Duplicate style writes are intentional.
        org $FF7A6A
com_68_selected_record_panel_draw_7a6a:
        bsr.w     $ffae4e
        move.w    #$c188,d5
        move.w    #$8280,($ff6aae).l
        tst.b     $2c(a0)
        beq.s     .at_7a88
        move.w    #$c280,($ff6aae).l
.at_7a88:
        bsr.w     $ff7d60
        move.w    #$8280,($ff6aae).l
        move.w    #$8280,($ff6aae).l
        tst.b     $2d(a0)
        beq.s     .at_7abe
        move.w    #$c280,($ff6aae).l
        move.w    ($ffced8).l,d0
        lea       ($23e801).l,a2
        move.b    (a2,d0.w),($21ab06).l
.at_7abe:
        clr.w     d1
        move.b    ($21ab06).l,d1
        mulu.w    #$9,d1
        lea       ($ff7bca).l,a3
        adda.l    d1,a3
        move.w    #$c318,d5
        move.w    #$8,d7
        bsr.w     $ff7d64
        move.w    #$8280,($ff6aae).l
        move.w    #$c41e,d5
        bsr.w     $ff7d42
        move.w    #$c520,d5
        bsr.w     $ff7d4c
        move.b    ($21ab07).l,d0
        move.w    #$c436,d5
        bsr.w     $ff7438
        clr.w     d1
        move.b    ($21ab04).l,d1
        lsl.w     #$3,d1
        lea       ($ffa674).l,a4
        move.b    $6(a4,d1.w),d0
        move.w    #$c536,d5
        bsr.w     $ff7438
        move.b    ($21ab0d).l,d0
        move.w    #$c61e,d5
        bsr.w     $ff7438
        lea       ($21ab08).l,a4
        move.w    #$c88a,d5
        move.w    #$3,d6
.at_7b3c:
        move.b    (a4)+,d0
        bsr.w     $ff7b74
        addi.w    #$100,d5
        dbra      d6,.at_7b3c
        lea       ($21ab10).l,a4
        move.w    #$c8a8,d5
        move.w    #$2,d6
.at_7b58:
        move.b    (a4)+,d0
        cmpi.b    #$ff,d0
        bne.s     .at_7b66
        bsr.w     $ff7b96
        bra.s     .at_7b6a
.at_7b66:
        bsr.w     $ff7b74
.at_7b6a:
        addi.w    #$100,d5
        dbra      d6,.at_7b58
        rts       
        ifne *-$FF7B74
        fail "com_68_selected_record_panel_draw_7a6a end mismatch"
        endif
