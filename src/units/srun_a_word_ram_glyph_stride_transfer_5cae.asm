; Shadowrun Sega CD -- SRUN_A Word RAM glyph-stride transfer at +0x5CAE
;
; Canonical range [0x5CAE,0x5CC8), runtime $00FF5CAE-$00FF5CC8.
; The matched +0x5C7C decimal-field routine calls this twice: once for each
; selected digit and while filling any remaining field positions. D3 selects
; a 0x80-byte stride from $00204400. This routine passes that address in A1
; to the local transfer helper at +0x3536, subtracts $0080 from D0, and
; returns. The transferred data and destination-field meanings remain unknown.
;
; Ghidra reports both incoming direct calls from +0x5C7C. The complete body
; and aligned instruction signature occur once across the 46-file comparison
; corpus, including both comparison-only vendor modules. The local matched
; caller and unique data path support inferred game-specific ownership;
; runtime execution and supplier attribution remain unobserved.

        org     $00ff5cae

srun_a_word_ram_glyph_stride_transfer_5cae:
        lsl.w   #$07,d3
        andi.l  #$0000ffff,d3
        lea.l   $00204400.l,a1
        adda.l  d3,a1
        bsr.w   $00ff3536
        subi.w  #$0080,d0
        rts

srun_a_word_ram_glyph_stride_transfer_5cae_end:
        ifne    srun_a_word_ram_glyph_stride_transfer_5cae_end-$00ff5cc8
        fail    "SRUN_A Word RAM glyph-stride transfer size/layout changed"
        endif
