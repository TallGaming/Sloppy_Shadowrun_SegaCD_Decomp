; Shadowrun Sega CD -- SRUN_S.PRG alternate bitmap-row expansion at +0x14D0
;
; Canonical [0x14D0,0x1524), 84 bytes / 27 M68000 instructions.
; Sub-CPU Program-RAM base $010000; runtime $0114D0-$011524.
; The low byte of D0 selects sixteen bytes at $5C000 + index*$10. Each
; source byte produces one longword at (A3)+, using eight four-bit shifts
; and the original byte OR operations. A3 advances by $40 in total.
;
; D1 alternates bit 3 after each source bit; D2 alternates the initial row
; phase. A clear source bit ORs D5 and reloads it from the next phase. A set
; bit ORs the full byte at $141A2 and sets D5 to one. Do not mask that byte
; or simplify the D5 carryover: both choices would alter the original code.
;
; BSRs +0x14BE/+0x14C6 are the two-byte fallback in maintained +0x13F0,
; which expands alternate records from $54000 and uses the same $141A2 byte.
; That local record/table/output path supports inferred game-specific
; ownership. The higher-level caller, field/visual meanings and runtime use
; remain unknown. The input table and neighboring routines remain preserved.
; Bytes and complete aligned signature each occur once across all 46
; inventory-hash-verified executables. Explicit absolute long addresses and
; byte/long shift widths retain the canonical encodings.

        org     $000114d0

existing_bitmap_table   equ     $0005c000
alternate_value_byte    equ     $000141a2
bitmap_index_mask       equ     $000000ff
bitmap_index_shift      equ     4
row_count_minus_one     equ     $000f
bit_count_minus_one     equ     7
phase_toggle            equ     $08

srun_s_alternate_bitmap_row_expand_14d0:
        andi.l  #bitmap_index_mask,d0
        lsl.l   #bitmap_index_shift,d0
        lea.l   existing_bitmap_table.l,a2
        adda.l  d0,a2
        move.b  #phase_toggle,d2
        move.b  d2,d1
        move.w  #row_count_minus_one,d7

srun_s_alternate_bitmap_row_expand_row:
        move.b  (a2)+,d0
        clr.l   d3
        move.b  d1,d5
        move.w  #bit_count_minus_one,d6

srun_s_alternate_bitmap_row_expand_bit:
        lsl.l   #4,d3
        lsl.b   #1,d0
        bcs.b   srun_s_alternate_bitmap_row_expand_set
        or.b    d5,d3
        eori.b  #phase_toggle,d1
        move.b  d1,d5
        bra.b   srun_s_alternate_bitmap_row_expand_next

srun_s_alternate_bitmap_row_expand_set:
        move.b  #1,d5
        or.b    alternate_value_byte.l,d3
        eori.b  #phase_toggle,d1

srun_s_alternate_bitmap_row_expand_next:
        dbra    d6,srun_s_alternate_bitmap_row_expand_bit
        move.l  d3,(a3)+
        eori.b  #phase_toggle,d2
        move.b  d2,d1
        dbra    d7,srun_s_alternate_bitmap_row_expand_row
        rts

srun_s_alternate_bitmap_row_expand_14d0_end:
        ifne    srun_s_alternate_bitmap_row_expand_14d0_end-$00011524
        fail    "SRUN_S alternate bitmap-row expansion size/layout changed"
        endif
