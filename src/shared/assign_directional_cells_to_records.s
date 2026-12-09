; Shadowrun Sega CD -- assign directional cells to active record slots
;
; COM_10.P [0x879E,0x87F6); 88 bytes in 31 COM overlays.
; A0 is the current record. Copy $FFBFE4 word and $FFC01E byte to its
; fields +$42 and +$41. The helper at entry+$594 builds five coordinate
; pairs at $21AD74: the origin followed by four directional cells. Scan
; five bytes at $FFBFF6; each nonzero record index selects a $80-byte
; record at $FFD000. Assign successive cell pairs to that record's +$42
; and call the separate coordinate helper at entry-$38F2.
; A0 is saved and restored. Other helper effects and record-index bounds
; are not fully established. Condition codes change; there is no direct
; VDP access. The existing directional-cell helper remains separate.

        org     $00ff879e

grid_origin             equ     $00ffbfe4
grid_direction          equ     $00ffc01e
record_index_list       equ     $00ffbff6
record_pool             equ     $00ffd000
directional_cells       equ     $0021ad74

assign_directional_cells_to_records:
        movem.l a0,-(a7)
        move.w  grid_origin.l,$42(a0)
        move.b  grid_direction.l,$41(a0)
        bsr.w   assign_directional_cells_to_records+$594
        lea     record_index_list.l,a2
        move.w  #4,d6
        clr.w   d5
.next_index:
        move.b  (a2)+,d0
        beq.b   .advance_index
        andi.l  #$000000ff,d0
        lsl.l   #7,d0
        addi.l  #record_pool,d0
        movea.l d0,a0
        move.w  d5,d4
        lsl.w   #1,d4
        lea     directional_cells.l,a3
        move.w  0(a3,d4.w),$42(a0)
        bsr.w   assign_directional_cells_to_records-$38f2
        addq.w  #1,d5
.advance_index:
        dbra    d6,.next_index
        movem.l (a7)+,a0
        rts

assign_directional_cells_to_records_end:
        ifne    assign_directional_cells_to_records_end-assign_directional_cells_to_records-$58
        fail    "directional cell assignment size changed"
        endif
