; Shadowrun Sega CD -- emit sprite entries for one game record
;
; Canonical example: SRUN_M.PRG [0x61CA,0x6330), 358 bytes.
; A0 points to a record; A2 points to a table of frame-table pointers.
; A1 points to the next eight-byte sprite entry and A4 to its sort byte.
; D7.W is the current sprite count. Each emitted entry advances A1/A4 and
; increments D7.W; emission stops when the count reaches $50.
; A0, A2 and A6 are preserved. D0-D7, A1, A3-A5 and condition codes can
; change. The record supplies flags at +$06/+$07, table indices at +$08/+$09,
; position words at +$0A/+$0E, tile attributes at +$2E and grid fields at
; +$42/+$43/+$47. Frame data begins with a count, then four words per entry.
; The routine reads the display state and game grid origin in RAM. It can
; write the sort scratch word at $FFCF8E. It does not access the VDP directly.

        org     $00ff61ca

display_mode            equ     $00ffc448
display_offset_0_x      equ     $00ffc49c
display_offset_1_x      equ     $00ffc49e
display_offset_0_y      equ     $00ffc44c
display_offset_1_y      equ     $00ffc44e
grid_origin_x           equ     $0021ab9e
grid_origin_y           equ     $0021aba0
sort_scratch            equ     $00ffcf8e
sort_mode               equ     $00ffcffe

emit_record_sprite_entries:
        ; In display mode 2, reject records outside the grid margins.
        cmpi.w  #$0002,display_mode.l
        bne.b   .select_offsets
        move.b  $42(a0),d4
        sub.b   grid_origin_x+1.l,d4
        bpl.b   .positive_grid_x
        neg.b   d4
        cmpi.b  #$02,d4
        bcc.b   .culled
        bra.b   .check_grid_y
.positive_grid_x:
        cmpi.b  #$18,d4
        bcc.b   .culled
.check_grid_y:
        move.b  $43(a0),d4
        sub.b   grid_origin_y+1.l,d4
        bpl.b   .positive_grid_y
        neg.b   d4
        cmpi.b  #$02,d4
        bcc.b   .culled
        bra.b   .select_offsets
.positive_grid_y:
        cmpi.b  #$10,d4
        bcs.b   .select_offsets
.culled:
        rts

        ; Select one of the two display offset pairs, or use zero offsets.
.select_offsets:
        move.w  display_offset_0_x.l,d5
        move.w  display_offset_0_y.l,d6
        btst    #6,$06(a0)
        bne.b   .find_frame
        move.w  display_offset_1_x.l,d5
        move.w  display_offset_1_y.l,d6
        btst    #5,$06(a0)
        bne.b   .find_frame
        moveq   #0,d5
        moveq   #0,d6
.find_frame:
        moveq   #0,d0
        move.b  $08(a0),d0
        lsl.w   #2,d0
        movea.l 0(a2,d0.w),a5
        moveq   #0,d0
        move.b  $09(a0),d0
        lsl.w   #2,d0
        movea.l 0(a5,d0.w),a3
        move.w  (a3)+,d0
        cmpi.w  #$ffff,d0
        bne.b   .read_sprite
        rts

        ; Form and clip both coordinates before reading the other two words.
.read_sprite:
        move.w  (a3)+,d1
        add.w   $0a(a0),d1
        add.w   d5,d1
        bmi.w   .next_sprite
        cmpi.w  #$0200,d1
        bcc.w   .next_sprite
        swap    d1
        move.w  (a3)+,d1
        add.w   $0e(a0),d1
        sub.w   d6,d1
        bmi.w   .next_sprite
        cmpi.w  #$0180,d1
        bcc.w   .next_sprite
        move.w  (a3)+,d2
        move.w  (a3)+,d3
        btst    #4,$06(a0)
        beq.b   .check_sort_mode
        move.w  $2e(a0),d4
        andi.w  #$e000,d4
        andi.w  #$1fff,d3
        or.w    d4,d3

        ; Use the entry's low byte or derive a sort byte from the grid row.
.check_sort_mode:
        tst.w   sort_mode.l
        beq.b   .entry_sort_byte
        move.w  d2,d4
        andi.w  #$00ff,d4
        beq.b   .entry_sort_byte
        andi.w  #$ff00,d2
        cmpi.b  #$05,$47(a0)
        bcc.b   .save_sort_scratch
        btst    #5,$07(a0)
        beq.b   .save_sort_scratch
        addq.w  #1,d4
.save_sort_scratch:
        move.w  d4,sort_scratch.l
        clr.w   d4
        move.b  $42(a0),d4
        sub.w   grid_origin_x.l,d4
        cmpi.w  #$0018,d4
        bcc.w   .next_sprite
        clr.w   d4
        move.b  $43(a0),d4
        sub.w   grid_origin_y.l,d4
        cmpi.w  #$0010,d4
        bcc.w   .next_sprite
        cmpi.w  #$000d,d4
        bcs.b   .derive_sort_byte
        move.w  #$000d,d4
.derive_sort_byte:
        subi.w  #$000d,d4
        neg.w   d4
        add.w   sort_scratch.l,d4
        bra.b   .write_sprite
.entry_sort_byte:
        move.w  d2,d4
        andi.w  #$00ff,d4
        andi.w  #$ff00,d2

        ; Store Y, size/link, tile attributes and X, then the sort byte.
.write_sprite:
        move.w  d1,(a1)+
        move.w  d2,(a1)+
        move.w  d3,(a1)+
        swap    d1
        move.w  d1,(a1)+
        move.b  d4,(a4)+
        addq.w  #1,d7
        cmpi.w  #$0050,d7
        bcc.b   .done
.next_sprite:
        dbra    d0,.read_sprite
.done:
        rts

emit_record_sprite_entries_end:
        ifne    emit_record_sprite_entries_end-emit_record_sprite_entries-$166
        fail    "record sprite emission size changed"
        endif
