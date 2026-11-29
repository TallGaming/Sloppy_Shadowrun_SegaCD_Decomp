; Shadowrun (Sega CD, Compile, 1996) -- COM_68.P per-record output builder
;
; Canonical identity: COM_68.P [0x3AA6, 0x3C0E), LBA 4522
; Runtime range:      $00FF3AA6-$00FF3C0E (overlay load base $00FF0000)
; Entry evidence:      callback/state scan calls $00FF3AA6 at +0x3A36.
;
; This routine filters one 128-byte state record, resolves a two-level table
; entry, clips its coordinates to fixed bounds, and appends four words plus a
; companion byte to caller-provided output lists. This resembles a clipped
; display-entry builder; the exact record and output formats remain unverified.

        org     $00ff3aa6

mode_word_ffc448                 equ     $00ffc448
record_x_byte_0021ab9f           equ     $0021ab9f
record_y_byte_0021aba1           equ     $0021aba1
record_x_word_0021ab9e           equ     $0021ab9e
record_y_word_0021aba0           equ     $0021aba0
scroll_x_word_ffc49c             equ     $00ffc49c
scroll_y_word_ffc44c             equ     $00ffc44c
alternate_x_word_ffc49e          equ     $00ffc49e
alternate_y_word_ffc44e          equ     $00ffc44e
output_count_word_ffced0         equ     $00ffced0
output_aux_count_word_ffced2     equ     $00ffced2
mode_palette_word_ffcf90         equ     $00ffcf90
record_state_byte_offset         equ     $06
record_table_index_offset        equ     $08
record_subtable_index_offset     equ     $09
record_x_offset                  equ     $0a
record_y_offset                  equ     $0e
record_attribute_word_offset     equ     $2e
x_clip_upper_bound               equ     $0200
x_clip_negative_margin           equ     $0002
y_clip_upper_bound               equ     $0180
y_clip_negative_margin           equ     $0002
per_record_entry_limit           equ     $0050

com_68_per_record_output_builder:
        ; Mode 2 applies an early edge test to the current state record.
        cmpi.w  #$0002,(mode_word_ffc448).l
        bne.b   .load_output_offsets

        move.b  $41(a0),d4
        sub.b   (record_x_byte_0021ab9f).l,d4
        bpl.b   .check_x_positive_margin
        neg.b   d4
        cmpi.b  #x_clip_negative_margin,d4
        bcc.b   .return
        bra.b   .check_y_margin

.check_x_positive_margin:
        cmpi.b  #$18,d4
        bcc.b   .return

.check_y_margin:
        move.b  $42(a0),d4
        sub.b   (record_y_byte_0021aba1).l,d4
        bpl.b   .check_y_positive_margin
        neg.b   d4
        cmpi.b  #y_clip_negative_margin,d4
        bcc.b   .return
        bra.b   .load_output_offsets

.check_y_positive_margin:
        cmpi.b  #$10,d4
        bcs.b   .load_output_offsets

.return:
        rts

.load_output_offsets:
        ; Select one of two offset pairs using state bits 6 and 5.
        move.w  (scroll_x_word_ffc49c).l,d5
        move.w  (scroll_y_word_ffc44c).l,d6
        btst.b  #6,record_state_byte_offset(a0)
        bne.b   .clear_output_counts

        move.w  (alternate_x_word_ffc49e).l,d5
        move.w  (alternate_y_word_ffc44e).l,d6
        btst.b  #5,record_state_byte_offset(a0)
        bne.b   .clear_output_counts
        moveq   #$00,d5
        moveq   #$00,d6

.clear_output_counts:
        clr.w   (output_count_word_ffced0).l
        clr.w   (output_aux_count_word_ffced2).l

        ; Resolve the record's table and subtable indices.
        moveq   #$00,d0
        move.b  record_table_index_offset(a0),d0
        lsl.w   #2,d0
        movea.l (a2,d0.w),a5

        moveq   #$00,d0
        move.b  record_subtable_index_offset(a0),d0
        lsl.w   #2,d0
        movea.l (a5,d0.w),a3

        ; D0 is the descriptor count; $FFFF in the first word ends the list.
        move.w  (a3)+,d0
.descriptor:
        cmpi.w  #$ffff,d0
        bne.b   .read_descriptor
        rts

.read_descriptor:
        ; Form and clip the horizontal coordinate.
        move.w  (a3)+,d1
        add.w   record_x_offset(a0),d1
        add.w   d5,d1
        bmi.w   .next_descriptor
        cmpi.w  #x_clip_upper_bound,d1
        bcc.w   .next_descriptor
        swap    d1

        ; Form and clip the vertical coordinate into D1's other word.
        move.w  (a3)+,d1
        add.w   record_y_offset(a0),d1
        sub.w   d6,d1
        bmi.w   .next_descriptor
        cmpi.w  #y_clip_upper_bound,d1
        bcc.w   .next_descriptor

        ; Read the two attribute words and merge optional high attribute bits.
        move.w  (a3)+,d2
        move.w  (a3)+,d3
        btst.b  #4,record_state_byte_offset(a0)
        beq.b   .select_palette
        move.w  record_attribute_word_offset(a0),d4
        andi.w  #$e000,d4
        andi.w  #$1fff,d3
        or.w    d4,d3

.select_palette:
        cmpi.w  #$0002,(mode_word_ffc448).l
        bne.b   .use_descriptor_palette
        move.w  d2,d4
        andi.w  #$00ff,d4
        beq.b   .use_descriptor_palette
        andi.w  #$ff00,d2
        move.w  d4,(mode_palette_word_ffcf90).l

        ; Mode 2 derives the companion byte from the record's second coordinate.
        clr.w   d4
        move.b  $41(a0),d4
        sub.w   (record_x_word_0021ab9e).l,d4
        cmpi.w  #$18,d4
        bcc.w   .next_descriptor
        clr.w   d4
        move.b  $42(a0),d4
        sub.w   (record_y_word_0021aba0).l,d4
        cmpi.w  #$10,d4
        bcc.w   .next_descriptor
        cmpi.w  #$0d,d4
        bcs.b   .adjust_palette
        move.w  #$000d,d4
.adjust_palette:
        subi.w  #$000d,d4
        neg.w   d4
        add.w   (mode_palette_word_ffcf90).l,d4
        bra.b   .append_output

.use_descriptor_palette:
        move.w  d2,d4
        andi.w  #$00ff,d4
        andi.w  #$ff00,d2

.append_output:
        ; Append the coordinate pair, attributes, and companion byte.
        move.w  d1,(a1)+
        move.w  d2,(a1)+
        move.w  d3,(a1)+
        swap    d1
        move.w  d1,(a1)+
        move.b  d4,(a4)+
        addq.w  #$01,(output_count_word_ffced0).l
        addq.w  #$01,d7
        cmpi.w  #per_record_entry_limit,d7
        bcc.b   .done

.next_descriptor:
        dbra.w  d0,.read_descriptor
.done:
        rts

com_68_per_record_output_builder_end:
        ifne    com_68_per_record_output_builder_end-$00ff3c0e
        fail    "COM_68 per-record output builder size/layout changed"
        endif
