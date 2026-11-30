; Shadowrun Sega CD -- SRUN_A.P decimal digit-pair VDP writer at +0x7E1E
;
; Canonical [0x7E1E,0x7E52), runtime $00FF7E1E-$00FF7E52. Ghidra records
; two incoming calls from the decimal conversion routine at +0x7DE2. That
; caller selects a four-byte record from the local table at +0x7E9C and
; supplies the digit index in D1. This routine writes the record's two
; words to the VDP data port, preparing D5 through the local helper +0x4016
; before each write. The caller's local glyph table and decimal conversion
; path support inferred game-specific ownership; exact glyph and VRAM
; meanings and runtime behavior remain unobserved.
;
; Exact bytes and the complete aligned instruction signature each occur once
; across the 46 hash-verified executable-bearing files. Ghidra reports the
; two calls at +0x7DF0 and +0x7E14; both are inside +0x7DE2.

        org     $00ff7e1e

digit_pair_table        equ     $00ff7e9c
vdp_control_prepare     equ     $00ff4016
vdp_data_port           equ     $00c00000

srun_a_decimal_digit_pair_vdp_writer_7e1e:
        lsl.w   #2,d1
        ori.w   #$0700,sr
        bsr.w   vdp_control_prepare
        move.w  (a3,d1.w),vdp_data_port
        andi.w  #$f8ff,sr
        addi.w  #$0080,d5
        ori.w   #$0700,sr
        bsr.w   vdp_control_prepare
        move.w  $2(a3,d1.w),vdp_data_port
        subi.w  #$0082,d5
        andi.w  #$f8ff,sr
        rts

srun_a_decimal_digit_pair_vdp_writer_7e1e_end:
        ifne    srun_a_decimal_digit_pair_vdp_writer_7e1e_end-$00ff7e52
        fail    "SRUN_A decimal digit-pair VDP writer size/layout changed"
        endif
