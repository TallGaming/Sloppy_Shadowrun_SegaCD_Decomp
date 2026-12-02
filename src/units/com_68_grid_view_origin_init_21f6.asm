; COM_68.P [21F6,2322), 300 bytes.
; Initialize grid/view origin and derived bounds. Maintained stream setup
; 21CA falls through here after consuming origin words; caller 2C74 also
; enters directly. A FFFF origin uses FFBFE4/5 minus view margins, clamped
; at zero. Reset view accumulators and derive pixel offsets and wrapped
; indices from the grid dimensions/origin at 21AB9E..A4. Conditional mode
; FFBD22/08 mirrors offsets before preserved state service 31E8.
; These origin producers feed maintained view bounds 9B3C and movement
; 6870/6950, supporting inferred game ownership. Helpers/data preserved;
; supplier, exact field meanings and runtime unknown.
        org $FF21F6
com_68_grid_view_origin_init_21f6:
        cmpi.w    #$ffff,($21ab9e).l
        bne.s     .at_222a
        clr.w     d0
        move.b    ($ffbfe4).l,d0
        subi.w    #$a,d0
        bpl.s     .at_2210
        clr.w     d0
.at_2210:
        move.w    d0,($21ab9e).l
        clr.w     d0
        move.b    ($ffbfe5).l,d0
        subq.w    #$6,d0
        bpl.s     .at_2224
        clr.w     d0
.at_2224:
        move.w    d0,($21aba0).l
.at_222a:
        clr.w     ($21ad96).l
        clr.w     ($21ad9a).l
        clr.w     ($21ad9e).l
        clr.w     ($21ada2).l
        clr.w     ($21abaa).l
        clr.w     ($21abac).l
        clr.w     ($21abd0).l
        clr.w     ($21abd2).l
        move.w    ($21aba2).l,d0
        move.w    d0,($21ada0).l
        subi.w    #$14,d0
        lsl.w     #$4,d0
        move.w    d0,($21ad98).l
        move.w    ($21aba4).l,d0
        move.w    d0,($21ada4).l
        subi.w    #$e,d0
        lsl.w     #$4,d0
        move.w    d0,($21ad9c).l
        andi.b    #$fc,($ffc3eb).l
        andi.b    #$ef,($ffc3e0).l
        clr.w     ($ffc44a).l
        move.w    ($21ab9e).l,d0
        lsl.w     #$4,d0
        move.w    d0,($21aba6).l
        neg.w     d0
        move.w    d0,($ffc49e).l
        move.w    ($21aba0).l,d0
        lsl.w     #$4,d0
        move.w    d0,($ffc44e).l
        move.w    d0,($21aba8).l
        move.w    ($21ab9e).l,d0
        lsl.w     #$1,d0
        andi.w    #$3f,d0
        move.w    d0,($21abc8).l
        move.w    ($21aba0).l,d0
        lsl.w     #$1,d0
        andi.w    #$1f,d0
        move.w    d0,($21abca).l
        cmpi.w    #$4,($ffbd22).l
        bne.s     .at_2314
        tst.w     ($ffbd08).l
        bne.s     .at_2314
        move.w    ($ffc49e).l,($ffc49c).l
        move.w    ($ffc44e).l,($ffc44c).l
.at_2314:
        jsr       ($ffa570).l
        move.w    #$8b00,d0
        bra.w     $ff31e8
        ifne *-$FF2322
        fail "com_68_grid_view_origin_init_21f6 end mismatch"
        endif
