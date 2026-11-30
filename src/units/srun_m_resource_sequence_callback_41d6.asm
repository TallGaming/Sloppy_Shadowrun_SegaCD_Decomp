; Shadowrun Sega CD -- SRUN_M.PRG resource-sequence callback at +0x41D6
;
; Canonical [0x41D6,0x4270), runtime $00FF41D6-$00FF4270 (154 bytes).
; The adjacent matched setup routine at +0x4184 passes A1=$00FF41D6 to
; preserved lookup helper +0x5232 before writing its returned record fields.
; This is local registration/record evidence, not a recovered direct call to
; this entry; runtime dispatch remains unobserved. This callback sets its
; output cursor from A0+$34 and source cursor from A0+$3C, ANDs eight longwords
; from the same 32-byte mask into each of $0168 output rows, and advances the
; source cursor by $20 after that pass. It then queues a transfer request
; through preserved helper +0x561A with D0=$5000, D1=$1680 and the output cursor
; in A1. The local record, mask stream at $00FF4270, output region at
; $00204560, and transfer parameters support inferred game-specific ownership.
; Shared scheduler/queue helpers and resource data remain outside this unit;
; field meanings are unnamed.
; Runtime behavior is unobserved.
;
; Entry follows the separate RTS at +0x41D4. The complete CFG terminates at
; RTS +0x426E, with +0x4270 retained as a separately referenced local address.
; Exact bytes and the complete aligned instruction signature each occur once
; across the 46 hash-verified executable-bearing files.

        org     $00ff41d6

sequence_callback_output_cursor  equ     $34
sequence_callback_mask_cursor    equ     $3c
sequence_callback_wait_ticks     equ     $26
sequence_callback_phase          equ     $28
sequence_callback_wait_helper    equ     $00ff531c
sequence_callback_tick_helper    equ     $00ff5334
sequence_callback_queue_helper   equ     $00ff561a
sequence_callback_finish_flag    equ     $00ffceb0

srun_m_resource_sequence_callback_41d6:
        move.w  #$00a0,d0
        bsr.w   sequence_callback_wait_helper
        subq.w  #2,$ffc49c.l
        bsr.w   sequence_callback_tick_helper
        move.w  #$003c,d0
        bsr.w   sequence_callback_wait_helper
        bsr.w   sequence_callback_tick_helper
        move.b  #$80,$06(a0)
        move.w  #$0010,sequence_callback_wait_ticks(a0)
        move.w  #$0001,sequence_callback_phase(a0)
        move.l  #$00ff4270,$3c(a0)
        move.l  #$00204560,sequence_callback_output_cursor(a0)
        bsr.w   sequence_callback_tick_helper

srun_m_resource_sequence_callback_wait_phase:
        subq.w  #1,sequence_callback_phase(a0)
        beq.s   srun_m_resource_sequence_callback_apply_mask
        rts

srun_m_resource_sequence_callback_apply_mask:
        move.w  #$0008,sequence_callback_phase(a0)
        movea.l sequence_callback_output_cursor(a0),a3
        move.w  #$0167,d4

srun_m_resource_sequence_callback_mask_row:
        movea.l sequence_callback_mask_cursor(a0),a2
        move.w  #$0007,d5

srun_m_resource_sequence_callback_mask_word:
        move.l  (a2)+,d0
        and.l   d0,(a3)+
        dbra    d5,srun_m_resource_sequence_callback_mask_word
        dbra    d4,srun_m_resource_sequence_callback_mask_row

        addi.l  #$20,sequence_callback_mask_cursor(a0)
        movea.l sequence_callback_output_cursor(a0),a1
        move.w  #$5000,d0
        move.w  #$1680,d1
        bsr.w   sequence_callback_queue_helper
        subq.w  #1,sequence_callback_wait_ticks(a0)
        beq.s   srun_m_resource_sequence_callback_complete
        rts

srun_m_resource_sequence_callback_complete:
        clr.b   sequence_callback_finish_flag.l
        bsr.w   sequence_callback_tick_helper
        rts

srun_m_resource_sequence_callback_41d6_end:
        ifne    srun_m_resource_sequence_callback_41d6_end-$00ff4270
        fail    "SRUN_M resource-sequence callback size/layout changed"
        endif
