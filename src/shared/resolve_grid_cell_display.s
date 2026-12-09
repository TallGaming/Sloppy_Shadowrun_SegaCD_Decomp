; Resolve the display for the current record's grid cell.
; COM_10.P [0x9E06,0x9E56), 80 bytes in 31 COM overlays.
;
; A0 points to the current record. If byte +$2D is nonzero, return with
; carry clear. Otherwise entry+$D2 uses grid coordinates in A0+$42/+$43,
; width $21ABA2 and grid pointer $FFCFB4 to return a cell word in A1.
; A zero low byte, or a low byte greater than $FFCE00.W+1, sets carry.
; For high bytes 1..31, use the $80-byte records at $FFD000 and call
; entry-$41A4 to load its display. Otherwise call entry-$416C for the
; fallback display. Both success paths clear carry. D0, D1, A1 and
; condition codes can change. The helpers can also change D2, D5, A2
; and A3. A7 is balanced; other register preservation is unproven.
; Grid coordinates, pointer bounds and helper side effects are unproven.

        org     $00ff9e06

display_limit           equ     $00ffce00
record_table            equ     $00ffd000

resolve_grid_cell_display:
        tst.b   $2d(a0)
        bne.b   .accept
        bsr.w   resolve_grid_cell_display+$d2
        move.w  (a1),d0
        andi.w  #$00ff,d0
        beq.b   .reject
        move.w  display_limit.l,d1
        addq.w  #1,d1
        cmp.w   d0,d1
        bcs.b   .reject
        move.w  (a1),d0
        lsr.w   #8,d0
        beq.b   .fallback
        cmpi.w  #$0020,d0
        bcc.b   .fallback
        andi.w  #$001f,d0
        mulu.w  #$0080,d0
        addi.l  #record_table,d0
        movea.l d0,a1
        bsr.w   resolve_grid_cell_display-$41a4
        bra.b   .accept
.fallback:
        bsr.w   resolve_grid_cell_display-$416c
.accept:
        andi.w  #$fffe,sr
        rts
.reject:
        ori.w   #1,sr
        rts

resolve_grid_cell_display_end:
        ifne    resolve_grid_cell_display_end-resolve_grid_cell_display-$50
        fail    "grid cell display resolver size changed"
        endif
