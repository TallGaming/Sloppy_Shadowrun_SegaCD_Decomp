; Shadowrun Sega CD -- SRUN_A Word RAM pair mirror at +0x564A
;
; Canonical range [0x564A,0x565E), runtime $00FF564A-$00FF565E.
; Reads two consecutive words from $00204400 and writes them to the
; SRUN_A RAM fields at $00FFCEAA and $00FFCEAC. The field meanings and
; runtime behavior are unknown.
;
; Ghidra reports eight incoming direct BSR references from +0x5050, +0x511E,
; +0x51FC, +0x5270, +0x52C2, +0x5318, +0x555C and +0x5D52. The surrounding
; call sequences also use SRUN_A transfer/update helpers. Exact bytes and the
; complete aligned instruction signature occur once across the 46-file
; comparison corpus, including both comparison-only vendor modules. These
; local call sites support an inferred game-specific role; supplier ownership
; is not established and runtime execution remains unobserved.

        org     $00ff564a

srun_a_word_ram_pair_mirror_564a:
        lea.l   $00204400.l,a4
        move.w  (a4)+,$00ffceaa.l
        move.w  (a4)+,$00ffceac.l
        rts

srun_a_word_ram_pair_mirror_564a_end:
        ifne    srun_a_word_ram_pair_mirror_564a_end-$00ff565e
        fail    "SRUN_A Word RAM pair mirror size/layout changed"
        endif
