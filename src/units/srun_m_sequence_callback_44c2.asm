; Shadowrun Sega CD -- SRUN_M.PRG sequence callback at +0x44C2
;
; Canonical [0x44C2,0x470A), runtime $00FF44C2-$00FF470A (584 bytes).
; The already matched setup routine at +0x4470 passes $00FF44C2 in A1 to
; preserved record lookup helper +0x5232 and initializes the returned local
; record fields. This callback runs several timed stages using the local tables
; at +0x4764/+0x4774 and callback records at +0x4784. It issues fixed transfer
; requests through preserved helper +0x561A, updates local mask/output cursors,
; and coordinates with separately matched stepper +0x470A at +0x465C/+0x469E.
; Its setup relationship, local tables, and state/transfer sequence support
; inferred game-specific ownership. Runtime invocation is unobserved. Tables
; and all generic timing, rendering, lookup, transfer and state helpers remain
; outside this enrollment; field and asset meanings are intentionally unnamed.
;
; Entry follows the separate RTS at +0x44C0. The complete internal CFG ends at
; RTS +0x4708; +0x470A is the separately enrolled sequence stepper.
; Exact bytes and the complete aligned instruction signature each occur once
; across the 46 hash-verified executable-bearing files.

        org     $00ff44c2

sequence_callback_count        equ     $26
sequence_callback_phase        equ     $28
sequence_callback_step_count   equ     $22
sequence_callback_data_cursor  equ     $3c
sequence_callback_buffer       equ     $34
sequence_callback_wait_helper  equ     $00ff531c
sequence_callback_tick_helper  equ     $00ff5334
sequence_callback_transfer     equ     $00ff561a
sequence_callback_render       equ     $00ff58ea
sequence_callback_state_change equ     $00ff5dca
sequence_callback_control      equ     $00ff5c1c
sequence_callback_ready        equ     $00ff5e20
sequence_callback_step         equ     $00ff470a
sequence_callback_global_count equ     $00ffc49c
sequence_callback_global_flag  equ     $00ffceb0
sequence_callback_asset_table_a equ    $00ff4764
sequence_callback_asset_table_b equ    $00ff4774
sequence_callback_record_table equ     $00ff4784

srun_m_sequence_callback_44c2:
        move.w  #$00a0,d0
        bsr.w   sequence_callback_wait_helper
        addq.w  #2,sequence_callback_global_count.l
        bsr.w   sequence_callback_tick_helper
        move.w  #$000c,sequence_callback_count(a0)
        move.w  #$0001,sequence_callback_phase(a0)

srun_m_sequence_callback_stage_a_tick:
        bsr.w   sequence_callback_tick_helper
        subq.w  #1,sequence_callback_phase(a0)
        beq.s   srun_m_sequence_callback_stage_a_start
        rts

srun_m_sequence_callback_stage_a_start:
        move.w  #$0002,sequence_callback_phase(a0)
        move.w  sequence_callback_count(a0),d0
        lea.l   sequence_callback_asset_table_a.l,a2
        movea.l (a2,d0.w),a1
        move.l  a1,sequence_callback_data_cursor(a0)
        move.w  #$0020,d0
        move.w  #$12c0,d1
        bsr.w   sequence_callback_transfer
        bsr.w   sequence_callback_tick_helper
        movea.l sequence_callback_data_cursor(a0),a1
        adda.l  #$2580,a1
        move.w  #$25a0,d0
        move.w  #$1350,d1
        bsr.w   sequence_callback_transfer
        bsr.w   sequence_callback_tick_helper
        move.w  sequence_callback_count(a0),d0
        lea.l   sequence_callback_asset_table_b.l,a2
        movea.l (a2,d0.w),a1
        move.l  a1,sequence_callback_data_cursor(a0)
        move.w  #$4c60,d0
        move.w  #$0ce0,d1
        bsr.w   sequence_callback_transfer
        bsr.w   sequence_callback_tick_helper
        movea.l sequence_callback_data_cursor(a0),a1
        adda.l  #$19c0,a1
        move.w  #$6620,d0
        move.w  #$0ce0,d1
        bsr.w   sequence_callback_transfer
        bsr.w   sequence_callback_tick_helper
        subq.w  #4,sequence_callback_count(a0)
        bpl.w   srun_m_sequence_callback_stage_a_tick
        move.w  #$003c,d0
        bsr.w   sequence_callback_wait_helper
        bsr.w   sequence_callback_tick_helper
        move.b  #$80,$06(a0)
        move.w  #$0010,sequence_callback_count(a0)
        move.w  #$0001,sequence_callback_phase(a0)
        move.l  #$00ff4270,sequence_callback_data_cursor(a0)
        move.l  #$00233380,sequence_callback_buffer(a0)

srun_m_sequence_callback_stage_b_tick:
        bsr.w   sequence_callback_tick_helper
        subq.w  #1,sequence_callback_phase(a0)
        beq.s   srun_m_sequence_callback_mask_stage
        rts

srun_m_sequence_callback_mask_stage:
        move.w  #$0008,sequence_callback_phase(a0)
        movea.l sequence_callback_buffer(a0),a3
        move.w  #$019b,d4

srun_m_sequence_callback_mask_row:
        movea.l sequence_callback_data_cursor(a0),a2
        move.w  #$0007,d5

srun_m_sequence_callback_mask_word:
        move.l  (a2)+,d0
        and.l   d0,(a3)+
        dbra    d5,srun_m_sequence_callback_mask_word
        dbra    d4,srun_m_sequence_callback_mask_row

        addi.l  #$20,sequence_callback_data_cursor(a0)
        movea.l sequence_callback_buffer(a0),a1
        move.w  #$4c60,d0
        move.w  #$0ce0,d1
        bsr.w   sequence_callback_transfer
        bsr.w   sequence_callback_tick_helper
        movea.l sequence_callback_buffer(a0),a1
        adda.l  #$19c0,a1
        move.w  #$6620,d0
        move.w  #$0ce0,d1
        bsr.w   sequence_callback_transfer
        subq.w  #1,sequence_callback_count(a0)
        bne.b   srun_m_sequence_callback_stage_b_tick
        clr.b   sequence_callback_global_flag.l
        bsr.w   sequence_callback_tick_helper
        tst.b   sequence_callback_global_flag.l
        bne.b   srun_m_sequence_callback_controls
        rts

srun_m_sequence_callback_controls:
        move.w  #$fec0,sequence_callback_global_count.l
        move.w  #$0009,d0
        bsr.w   sequence_callback_render
        movea.l $ffce8e.l,a2
        adda.l  #$02c0,a2
        move.b  #$01,d0
        bsr.w   sequence_callback_state_change
        bsr.w   sequence_callback_tick_helper
        move.b  #$00,$06(a0)
        move.l  #sequence_callback_record_table,sequence_callback_buffer(a0)
        move.w  #$000a,sequence_callback_count(a0)
        move.w  #$0001,sequence_callback_step_count(a0)
        bsr.w   sequence_callback_step
        clr.w   sequence_callback_global_count.l
        move.w  #$0004,d0
        bsr.w   sequence_callback_wait_helper
        bsr.w   sequence_callback_tick_helper
        movea.l $ffce8e.l,a2
        adda.l  #$0160,a2
        move.b  #$01,d0
        bsr.w   sequence_callback_state_change
        bsr.w   sequence_callback_tick_helper

        move.l  #sequence_callback_record_table,sequence_callback_buffer(a0)
        move.w  #$000a,sequence_callback_count(a0)
        move.w  #$0001,sequence_callback_step_count(a0)

srun_m_sequence_callback_repeat_step:
        bsr.w   sequence_callback_step
        subq.w  #1,sequence_callback_count(a0)
        bne.b   srun_m_sequence_callback_repeat_step
        bsr.w   sequence_callback_tick_helper
        movea.l $ffce8e.l,a2
        clr.b   d0
        move.b  #$01,d1
        bsr.w   sequence_callback_control
        movea.l $ffce8e.l,a2
        move.b  #$01,d0
        move.b  #$01,d1
        bsr.w   sequence_callback_control
        movea.l $ffce8e.l,a2
        move.b  #$02,d0
        move.b  #$01,d1
        bsr.w   sequence_callback_control
        movea.l $ffce8e.l,a2
        move.b  #$03,d0
        move.b  #$01,d1
        bsr.w   sequence_callback_control
        bsr.w   sequence_callback_tick_helper
        bsr.w   sequence_callback_ready
        bcc.s   srun_m_sequence_callback_ready
        rts

srun_m_sequence_callback_ready:
        clr.b   sequence_callback_global_flag.l
        bsr.w   sequence_callback_tick_helper
        rts

srun_m_sequence_callback_44c2_end:
        ifne    srun_m_sequence_callback_44c2_end-$00ff470a
        fail    "SRUN_M sequence callback size/layout changed"
        endif
