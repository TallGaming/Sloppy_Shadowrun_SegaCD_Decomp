; Shadowrun Sega CD -- SRUN_S.PRG matrix word scale at +0x08A6
;
; Canonical [0x08A6,0x08BA), 20 bytes / six M68000 instructions.
; Sub-CPU Program-RAM base $010000; runtime $0108A6-$0108BA.
; Multiply the signed low word of D2 by the signed word at $10574, then
; arithmetic-shift the 32-bit product right by eight. Preserve full D0.
; The coefficient format and mathematical coordinate system are unnamed.
;
; Verified BSRs +0x07F2/+0x0802 are in maintained matrix builder +0x07CA.
; Maintained mode builder +0x0618 calls that builder at +0x067E/+0x06C8
; and consumes its records while writing the parameter block at $FF8058.
; This local mode/table/record path supports inferred game-specific
; ownership despite Ghidra's missing caller XREFs. Field meanings and runtime
; use remain unknown; adjacent lookup routines and tables are preserved.
; Bytes and complete aligned signature each occur once across 46 verified
; executables. The single-register MOVEM forms retain the canonical width.

        org     $000108a6

matrix_scale_word       equ     $00010574
product_shift           equ     8

srun_s_matrix_word_scale_08a6:
        movem.l d0,-(sp)
        move.w  matrix_scale_word.l,d0
        muls.w  d0,d2
        asr.l   #product_shift,d2
        movem.l (sp)+,d0
        rts

srun_s_matrix_word_scale_08a6_end:
        ifne    srun_s_matrix_word_scale_08a6_end-$000108ba
        fail    "SRUN_S matrix word scale size/layout changed"
        endif
