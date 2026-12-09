; Test the current record's grid cell against its record limit.
; COM_10.P [0x4ECE,0x4F10), 66 bytes in 31 overlays.
; A0 points to a record with grid X/Y bytes at +$42/+$43. The word-grid
; width is at $21ABA2 and its pointer is at $FFCFB4. Carry is clear when
; the cell low byte is nonzero and no greater than record byte +$49 plus 1;
; otherwise carry is set. D0, D1, A1 and condition codes change. Coordinate,
; pointer and grid bounds are not proven.

        org     $00ff4ece

grid_width              equ     $0021aba2
grid_pointer            equ     $00ffcfb4

test_record_grid_cell:
        clr.w   d0
        move.b  $43(a0),d0
        move.w  grid_width.l,d1
        lsl.w   #1,d1
        mulu.w  d1,d0
        clr.l   d1
        move.b  $42(a0),d1
        lsl.w   #1,d1
        add.l   d1,d0
        movea.l grid_pointer.l,a1
        adda.l  d0,a1
        move.w  (a1),d0
        andi.w  #$00ff,d0
        beq.b   .reject
        clr.w   d1
        move.b  $49(a0),d1
        addq.w  #1,d1
        cmp.w   d0,d1
        bcs.b   .reject
        andi.w  #$fffe,sr
        rts
.reject:
        ori.w   #1,sr
        rts

test_record_grid_cell_end:
        ifne    test_record_grid_cell_end-test_record_grid_cell-$42
        fail    "record grid cell test size changed"
        endif
