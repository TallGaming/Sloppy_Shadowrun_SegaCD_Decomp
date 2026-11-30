; Shadowrun Sega CD -- SRUN_S.PRG buffer-descriptor appender at +0x0504
;
; Canonical [0x0504,0x053A), runtime $00010504-$0001053A (54 bytes). Local
; wrapper +0x04B8 sets A1=$0005F800, calls the adjacent two-record appender
; +0x04C8, then calls this routine at +0x04C2. This routine reads up to four
; words from mapped region $00014160. For each nonzero word it checks the
; shared byte index at $0005F822, returns if the index has reached eight,
; otherwise increments the index and appends bits 8-14 of the word at (A1,index).
; The direct caller, preceding record path, shared buffer/index and mapped
; input region support inferred game-specific ownership. The mapped table and
; other appenders remain outside this unit; record meanings and runtime
; execution are unobserved.
;
; Entry follows a separate RTS at +0x0502. The complete CFG ends at RTS
; +0x0538; +0x053A starts a separately preserved handler.
; Exact bytes and the complete aligned instruction signature each occur once
; across the 46 hash-verified executable-bearing files.

        org     $00010504

srun_s_descriptor_source      equ     $00014160
srun_s_descriptor_byte_index  equ     $0005f822

srun_s_buffer_descriptor_append_0504:
        lea.l   srun_s_descriptor_source.l,a0
        move.w  #$0003,d0

srun_s_buffer_descriptor_next:
        move.w  (a0)+,d1
        beq.w   srun_s_buffer_descriptor_advance
        move.w  srun_s_descriptor_byte_index.l,d2
        cmpi.w  #$0008,d2
        bcs.w   srun_s_buffer_descriptor_store
        rts

srun_s_buffer_descriptor_store:
        addq.w  #1,srun_s_descriptor_byte_index.l
        lsr.w   #8,d1
        andi.b  #$7f,d1
        move.b  d1,(a1,d2.w)

srun_s_buffer_descriptor_advance:
        dbra    d0,srun_s_buffer_descriptor_next

srun_s_buffer_descriptor_done:
        rts

srun_s_buffer_descriptor_append_0504_end:
        ifne    srun_s_buffer_descriptor_append_0504_end-$0001053a
        fail    "SRUN_S buffer-descriptor appender size/layout changed"
        endif
