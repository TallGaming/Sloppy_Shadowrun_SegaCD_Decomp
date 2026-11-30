; Shadowrun Sega CD -- SRUN_S.PRG two-record buffer appender at +0x04C8
;
; Canonical [0x04C8,0x0504), runtime $000104C8-$00010504 (60 bytes). Local
; wrapper +0x04B8 sets A1=$0005F800 and calls this function before separately
; calling appender +0x0504. This routine scans two words from mapped region
; $0001415A. For each nonzero word it checks the shared index at $0005F822,
; returns if the index is at least eight, otherwise increments it and stores
; the word's low byte at buffer offset +$08, its high byte at +$00, and zero
; at +$10 for that indexed record. The direct local wrapper, mapped input,
; shared buffer/index and following appender support inferred game-specific
; ownership. Mapped data and neighboring code remain outside this unit; field
; meanings and runtime behavior are unobserved.
;
; The complete CFG ends at RTS +0x0502; +0x0504 starts a separately enrolled
; appender. Exact bytes and the complete aligned instruction signature each
; occur once across the 46 hash-verified executable-bearing files.

        org     $000104c8

srun_s_descriptor_pair_source    equ     $0001415a
srun_s_descriptor_pair_index     equ     $00005f822

srun_s_buffer_descriptor_pair_append_04c8:
        lea.l   srun_s_descriptor_pair_source.l,a0
        move.w  #$0001,d0

srun_s_buffer_descriptor_pair_next:
        move.w  (a0)+,d1
        beq.w   srun_s_buffer_descriptor_pair_advance
        move.w  srun_s_descriptor_pair_index.l,d2
        cmpi.w  #$0008,d2
        bcs.w   srun_s_buffer_descriptor_pair_store
        rts

srun_s_buffer_descriptor_pair_store:
        addq.w  #1,srun_s_descriptor_pair_index.l
        move.b  d1,$08(a1,d2.w)
        lsr.w   #8,d1
        move.b  d1,$00(a1,d2.w)
        move.b  #$00,$10(a1,d2.w)

srun_s_buffer_descriptor_pair_advance:
        dbra    d0,srun_s_buffer_descriptor_pair_next
        rts

srun_s_buffer_descriptor_pair_append_04c8_end:
        ifne    srun_s_buffer_descriptor_pair_append_04c8_end-$00010504
        fail    "SRUN_S two-record buffer appender size/layout changed"
        endif
