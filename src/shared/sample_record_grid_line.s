; Sample grid-cell flags along a line between two records.
; COM_42.P [0x5E98,0x5F40); 168 bytes in 6 overlays.
; The caller at +$5E78 supplies A1 and an index to the record helper.
; The routine advances the first record in sixteen fixed-point steps,
; stores the greatest cell bits $C0 at $FFC53C, then restores its position.
; Grid indices, record pointers and helper effects are not established.

        org     $00ff5e98

grid_width                   equ     $00ffc3f4
search_grid_base             equ     $0022c000
sampled_cell_flags           equ     $00ffc53c
lookup_record                equ     $00ff724e

sample_record_grid_line:
        ; Get the other record and calculate one sixteenth of each delta.
        movem.l   d0-d5,-(a7)
        bsr.w     lookup_record
        movea.l   d0,a3
        clr.b     sampled_cell_flags.l
        move.w    $a(a3),d0
        sub.w     $a(a1),d0
        move.w    $e(a3),d1
        sub.w     $e(a1),d1
        swap      d0
        swap      d1
        clr.w     d0
        clr.w     d1
        asr.l     #$4,d0
        asr.l     #$4,d1
        move.l    $a(a1),d2
        move.l    $e(a1),d3
        ; Save the original position before sampling sixteen grid cells.
        movem.l   d2-d3,-(a7)
        move.w    #$f,d4
.sample_next_cell:
        ; Advance, locate the cell and retain the largest masked value.
        add.l     d0,$a(a1)
        add.l     d1,$e(a1)
        move.w    $a(a1),d2
        move.w    $e(a1),d3
        subi.w    #$80,d2
        andi.l    #$ffff,d2
        divu.w    #$18,d2
        subi.w    #$80,d3
        andi.l    #$ffff,d3
        divu.w    #$18,d3
        move.w    grid_width.l,d5
        lsl.w     #$1,d5
        mulu.w    d5,d3
        lsl.w     #$1,d2
        add.w     d3,d2
        lea.l     search_grid_base.l,a5
        adda.w    d2,a5
        move.b    (a5),d5
        andi.b    #$c0,d5
        cmp.b     sampled_cell_flags.l,d5
        bcs.b     .next_sample
        move.b    d5,sampled_cell_flags.l
.next_sample:
        dbra      d4,.sample_next_cell
        ; Restore the record position and saved registers.
        movem.l   (a7)+,d2-d3
        move.l    d2,$a(a1)
        move.l    d3,$e(a1)
        movem.l   (a7)+,d0-d5
        rts

sample_record_grid_line_end:
        ifne    sample_record_grid_line_end-sample_record_grid_line-$a8
        fail    "sample_record_grid_line size changed"
        endif
