; Shadowrun Sega CD -- transfer a scrolled tilemap window to the VDP
;
; SRUN_M.PRG [0x100C,0x10F0), 228 bytes, in 34 overlays.
; Primary entry +$00 loads A2=$237400 and forms D5 from the scroll words
; at $21ABC8/$21ABCA. Secondary entry +$1C is an external branch target:
; it requires the caller to supply A2 and the VDP destination in D5.W.
; Both entries read the two scroll words and write tile words to $C00000.
; The helper at entry+$62C writes the VDP control port $C00004 from D5.W
; and preserves D7. It is byte-identical in the 34 audited overlays.
; A2 advances past the source words; D2-D7 and condition codes change.
; D0, A0-A1 and A3-A6 are preserved. D1 changes at the primary entry;
; D5 is saved only across a wrapped part of each row. A7 is balanced.
; The VDP address/data state changes.

        org     $00ff100c

tilemap_buffer          equ     $00237400
scroll_x                equ     $0021abc8
scroll_y                equ     $0021abca
vdp_data_port           equ     $00c00000

draw_scrolled_tilemap:
        lea     tilemap_buffer.l,a2
        move.w  scroll_x.l,d5
        move.w  scroll_y.l,d1
        lsl.w   #1,d5
        lsl.w   #7,d1
        add.w   d1,d5
        addi.w  #$e000,d5

        ; Alternate entry +$1C: A2 and D5 are already set by the caller.
draw_scrolled_tilemap_shared_body:
        move.w  #$0040,d2
        sub.w   scroll_x.l,d2
        cmpi.w  #$002a,d2
        bcs.b   .horizontal_wrap
        move.w  #$002a,d2
        clr.w   d3
        bra.b   .vertical_size
.horizontal_wrap:
        move.w  #$002a,d3
        sub.w   d2,d3

.vertical_size:
        move.w  #$0020,d6
        sub.w   scroll_y.l,d6
        cmpi.w  #$001e,d6
        bcs.b   .vertical_wrap
        move.w  #$001e,d6
        clr.w   d7
        bra.b   .first_rows
.vertical_wrap:
        move.w  #$001e,d7
        sub.w   d6,d7

        ; Write rows up to the bottom edge, splitting at the right edge.
.first_rows:
        subq.w  #1,d6
.first_row:
        bsr.w   draw_scrolled_tilemap+$062c
        move.w  d2,d4
        subq.w  #1,d4
.first_row_left:
        move.w  (a2)+,vdp_data_port.l
        dbra    d4,.first_row_left
        tst.w   d3
        beq.b   .first_row_done
        movem.l d5,-(a7)
        add.w   d2,d5
        add.w   d2,d5
        subi.w  #$0080,d5
        bsr.w   draw_scrolled_tilemap+$062c
        move.w  d3,d4
        subq.w  #1,d4
.first_row_right:
        move.w  (a2)+,vdp_data_port.l
        dbra    d4,.first_row_right
        movem.l (a7)+,d5
.first_row_done:
        addi.w  #$0080,d5
        dbra    d6,.first_row
        tst.w   d7
        beq.b   .done

        ; Wrap the VDP destination to the top and write the remaining rows.
        andi.w  #$e07e,d5
.wrapped_row:
        bsr.w   draw_scrolled_tilemap+$062c
        move.w  d2,d4
        subq.w  #1,d4
.wrapped_row_left:
        move.w  (a2)+,vdp_data_port.l
        dbra    d4,.wrapped_row_left
        tst.w   d3
        beq.b   .wrapped_row_done
        movem.l d5,-(a7)
        add.w   d2,d5
        add.w   d2,d5
        subi.w  #$0080,d5
        bsr.w   draw_scrolled_tilemap+$062c
        move.w  d3,d4
        subq.w  #1,d4
.wrapped_row_right:
        move.w  (a2)+,vdp_data_port.l
        dbra    d4,.wrapped_row_right
        movem.l (a7)+,d5
.wrapped_row_done:
        addi.w  #$0080,d5
        dbra    d7,.wrapped_row
.done:
        rts

draw_scrolled_tilemap_end:
        ifne    draw_scrolled_tilemap_shared_body-draw_scrolled_tilemap-$1c
        fail    "tilemap secondary entry moved"
        endif
        ifne    draw_scrolled_tilemap_end-draw_scrolled_tilemap-$e4
        fail    "tilemap size changed"
        endif
