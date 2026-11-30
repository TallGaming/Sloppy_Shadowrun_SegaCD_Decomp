; Shadowrun Sega CD -- SRUN_S.PRG pointer-table result-pair handler at +0x0A5A
;
; Canonical [0x0A5A,0x0A72), runtime $00010A5A-$00010A72 (24 bytes).
; This is entry 1/10 in the validated runtime-address table at file +0x0A0E.
; It passes local data +0x1192 to preserved Sub-CPU helper $5F16, then stores
; D0/D1 at shared result slots $0008005E/$00080060 and returns. Neighboring
; table handlers use distinct local inputs and status handling. The table slot,
; game-local data address and pair of result writes support inferred
; game-specific ownership; the helper and downstream result consumer remain
; outside this source. Runtime execution and field meanings are unobserved.
;
; Exact bytes and the complete aligned instruction signature each occur once
; across the 46 hash-verified executable-bearing files.

        org     $00010a5a

srun_s_result_pair_data      equ     $00011192
srun_s_result_pair_helper    equ     $00005f16
srun_s_result_word_a         equ     $0008005e
srun_s_result_word_b         equ     $00080060

srun_s_table_result_pair_handler_0a5a:
        lea.l   srun_s_result_pair_data.l,a1
        jsr     srun_s_result_pair_helper.w
        move.w  d0,srun_s_result_word_a.l
        move.w  d1,srun_s_result_word_b.l
        rts

srun_s_table_result_pair_handler_0a5a_end:
        ifne    srun_s_table_result_pair_handler_0a5a_end-$00010a72
        fail    "SRUN_S table result-pair handler size/layout changed"
        endif
