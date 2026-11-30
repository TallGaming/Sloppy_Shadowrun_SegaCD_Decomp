; Shadowrun Sega CD -- SRUN_A.P glyph/decimal stager at +0x7A2E
;
; Canonical [0x7A2E,0x7AC8), runtime $00FF7A2E-$00FF7AC8. Direct callers at
; +0x666A, +0x6DAC and +0x7978 pass a numeric value in D0, source bytes in A3
; and a destination block in A2. The first pass maps 18 source bytes to
; glyph identifiers based at $21E1, with the secondary column offset chosen
; by $FFCFE9. In the alternate layout it also writes the $20E0 fill value,
; converts D0 into five decimal digit selectors using the overlay digit table
; at +0x7E9C, and sends each selector to the existing renderer at +0x7AC8.
; The local record contents and displayed meanings are
; unnamed. Its data-table, list-builder and selected-value callers support
; inferred game-specific ownership. Runtime behavior is unobserved; the
; digit renderer remains outside this source.
;
; Exact bytes and the complete aligned instruction signature each occur once
; across the 46 hash-verified executable-bearing files.

        org     $00ff7a2e

layout_selector         equ     $00ffcfe9
digit_selector_table    equ     $00ff7e9c
digit_renderer          equ     $00ff7ac8
glyph_base              equ     $21e1
alternate_fill          equ     $20e0

srun_a_glyph_and_decimal_stager_7a2e:
        movem.l d0,-(sp)
        move.w  #$0011,d7

srun_a_glyph_and_decimal_stager_glyph_loop:
        move.b  (a3)+,d0
        andi.w  #$00ff,d0
        lsl.w   #$01,d0
        addi.w  #glyph_base,d0
        move.w  d0,(a2)
        addq.w  #$01,d0
        cmpi.b  #$01,layout_selector.l
        bne.s   srun_a_glyph_and_decimal_stager_alternate_column
        move.w  d0,$24(a2)
        bra.s   srun_a_glyph_and_decimal_stager_next_glyph

srun_a_glyph_and_decimal_stager_alternate_column:
        move.w  d0,$30(a2)

srun_a_glyph_and_decimal_stager_next_glyph:
        addq.l  #$02,a2
        dbra    d7,srun_a_glyph_and_decimal_stager_glyph_loop
        cmpi.b  #$01,layout_selector.l
        bne.s   srun_a_glyph_and_decimal_stager_fill_layout
        movem.l (sp)+,d0
        rts

srun_a_glyph_and_decimal_stager_fill_layout:
        move.w  #alternate_fill,(a2)
        move.w  #alternate_fill,$30(a2)
        addq.l  #$02,a2
        movem.l (sp)+,d0
        addq.l  #$08,a2
        andi.l  #$0000ffff,d0
        move.w  #$0005,d4
        lea.l   digit_selector_table.l,a3
        divu.w  #$000a,d0
        move.l  d0,d1
        swap    d1
        bsr.w   digit_renderer
        subq.w  #$01,d4
        beq.s   srun_a_glyph_and_decimal_stager_done
        subq.w  #$01,d4

srun_a_glyph_and_decimal_stager_digit_loop:
        andi.l  #$0000ffff,d0
        divu.w  #$000a,d0
        move.l  d0,d1
        swap    d1
        tst.w   d1
        bne.s   srun_a_glyph_and_decimal_stager_emit_digit
        tst.w   d0
        bne.s   srun_a_glyph_and_decimal_stager_emit_digit
        move.w  #$000a,d1

srun_a_glyph_and_decimal_stager_emit_digit:
        bsr.w   digit_renderer
        dbra    d4,srun_a_glyph_and_decimal_stager_digit_loop

srun_a_glyph_and_decimal_stager_done:
        rts

srun_a_glyph_and_decimal_stager_7a2e_end:
        ifne    srun_a_glyph_and_decimal_stager_7a2e_end-$00ff7ac8
        fail    "SRUN_A glyph/decimal stager size/layout changed"
        endif
