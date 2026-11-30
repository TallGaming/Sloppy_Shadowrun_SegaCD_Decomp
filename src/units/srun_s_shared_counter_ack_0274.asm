; Shadowrun Sega CD -- SRUN_S.PRG shared-counter acknowledgement at +0x0274
;
; Canonical [0x0274,0x0290), runtime $00010274-$00010290 (28 bytes). The
; adjacent local sequence at +0x0248 increments $00010212 while preserving SR;
; +0x0264 polls that same word. This routine loads acknowledgement word
; $00010214, waits until request word $00010212 differs, then copies the latest
; request value into the acknowledgement word and returns. This local
; Sub-CPU request/acknowledgement protocol supports inferred game-specific
; ownership. No incoming call or pointer reference was recovered, so runtime
; reachability is unobserved. Field purpose beyond the observed counter flow
; is unnamed.
;
; Exact bytes and the complete aligned instruction signature each occur once
; across the 46 hash-verified executable-bearing files.

        org     $00010274

srun_s_shared_request_counter equ     $00010212
srun_s_shared_ack_counter     equ     $00010214

srun_s_shared_counter_ack_0274:
        move.w  srun_s_shared_ack_counter.l,d0

srun_s_shared_counter_wait:
        cmp.w   srun_s_shared_request_counter.l,d0
        beq.s   srun_s_shared_counter_wait
        move.w  srun_s_shared_request_counter.l,d0
        move.w  d0,srun_s_shared_ack_counter.l
        rts

srun_s_shared_counter_ack_0274_end:
        ifne    srun_s_shared_counter_ack_0274_end-$00010290
        fail    "SRUN_S shared-counter acknowledgement size/layout changed"
        endif
