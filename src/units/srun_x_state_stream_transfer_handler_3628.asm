; Shadowrun (Sega CD, Compile, 1996) -- SRUN_X state-stream transfer handler
;
; Canonical identity: SRUN_X.P [0x3628, 0x374E), LBA 4672
; CPU/load mapping:    Main-CPU 68000; overlay runtime base $FF0000
; Runtime range:      $FF3628-$FF374E
; Entry evidence:     the state stream initialized at +0x34E0 contains the
;                     absolute callback pointer $FF3628 at file offset 0x3E7E.
;                     The dispatcher at +0x34EE loads that pointer and JMPs
;                     through it. This handler consumes the following two
;                     words, then resumes the stream through +0x34EE.
;
; The handler loads a state-table row, updates the mailbox, and processes the
; stream's $212800-based data into two staging regions. State and data meanings
; remain unverified.

        org     $00ff3628

state_stream_record_index_00ffce76 equ $00ffce76
state_stream_record_word_00ffce78  equ $00ffce78
state_stream_record_count_00ffce7a equ $00ffce7a
state_stream_record_end_00ffce7e   equ $00ffce7e
state_stream_callback_00ff34ee     equ $00ff34ee
state_stream_record_load_00ff3830  equ $00ff3830
state_stream_selected_dispatch_00ff3866 equ $00ff3866
state_stream_vdp_setup_00ff321c    equ $00ff321c
state_stream_vdp_wait_00ff322a     equ $00ff322a
state_stream_vdp_stop_00ff3202     equ $00ff3202
state_stream_data_unpack_00ff2faa  equ $00ff2faa
state_stream_vdp_transfer_00ff277e equ $00ff277e
state_stream_transfer_complete_00ff2498 equ $00ff2498
state_stream_mailbox_word_00200002 equ $00200002
state_stream_mailbox_control_00200000 equ $00200000
state_stream_work_buffer_00204b20  equ $00204b20
state_stream_input_00212800        equ $00212800
state_stream_stage_a_00200200      equ $00200200
state_stream_stage_b_00202b60      equ $00202b60
state_stream_mailbox_transfer_size equ $000d2800
state_stream_clear_longword_count  equ $026f
state_stream_source_xfer_size      equ $43c0
state_stream_source_xfer_mode      equ $14b0
state_stream_target_xfer_size      equ $6d20
state_stream_target_xfer_mode      equ $14c0
state_stream_end_marker            equ $ffff
state_stream_callback_flag         equ $ff

srun_x_state_stream_transfer_handler:
        move.w  (a1)+,(state_stream_record_index_00ffce76).l
        move.w  (a1)+,$26(a0)
        move.l  a1,$3c(a0)
        lea.l   (state_stream_work_buffer_00204b20).l,a2
        move.w  #state_stream_clear_longword_count,d0
.clear_work_buffer:
        clr.l   (a2)+
        dbra    d0,.clear_work_buffer
        bsr.w   state_stream_record_load_00ff3830
        bsr.w   state_stream_selected_dispatch_00ff3866
        tst.b   $2c(a0)
        bne.b   .advance_record
        move.w  (state_stream_record_word_00ffce78).l,d0
        move.w  d0,(state_stream_mailbox_word_00200002).l
        move.l  #state_stream_mailbox_transfer_size,$200006.l
        bset.b  #0,(state_stream_mailbox_control_00200000).l
        bsr.w   state_stream_vdp_setup_00ff321c
        bsr.w   state_stream_vdp_wait_00ff322a
.advance_record:
        addq.w  #1,(state_stream_record_word_00ffce78).l
        subq.b  #1,(state_stream_record_count_00ffce7a).l
.advance_record_count:
        tst.b   (state_stream_record_count_00ffce7a).l
        bne.b   .submit_mailbox
        subq.w  #1,$26(a0)
        beq.b   .record_batch_done
        bsr.w   state_stream_record_load_00ff3830
        bra.b   .submit_mailbox
.record_batch_done:
        cmpi.w  #state_stream_end_marker,(state_stream_record_end_00ffce7e).l
        bne.b   .set_callback_flag
        bsr.w   state_stream_vdp_stop_00ff3202
        clr.b   $2c(a0)
        bra.b   .begin_data_transfer
.set_callback_flag:
        move.b  #state_stream_callback_flag,$2c(a0)
        move.w  (state_stream_record_end_00ffce7e).l,d0
        bra.b   .submit_mailbox_from_end
.submit_mailbox:
        move.w  (state_stream_record_word_00ffce78).l,d0
.submit_mailbox_from_end:
        move.w  d0,(state_stream_mailbox_word_00200002).l
        move.l  #state_stream_mailbox_transfer_size,$200006.l
        bset.b  #0,(state_stream_mailbox_control_00200000).l
        bsr.w   state_stream_vdp_setup_00ff321c
.begin_data_transfer:
        move.l  #state_stream_input_00212800,$34(a0)
.next_data_block:
        movea.l $34(a0),a1
        move.b  (a1),d0
        move.b  $1(a1),d1
        or.w    d1,d0
        beq.b   .data_transfer_done
        lea.l   (state_stream_stage_a_00200200).l,a2
        bsr.w   state_stream_data_unpack_00ff2faa
        move.l  a1,$34(a0)
        lea.l   (state_stream_stage_a_00200200).l,a1
        move.w  #state_stream_source_xfer_size,d0
        move.w  #state_stream_source_xfer_mode,d1
        bsr.w   state_stream_vdp_transfer_00ff277e
        bsr.w   state_stream_transfer_complete_00ff2498
        lea.l   (state_stream_stage_b_00202b60).l,a1
        move.w  #state_stream_target_xfer_size,d0
        move.w  #state_stream_target_xfer_mode,d1
        bsr.w   state_stream_vdp_transfer_00ff277e
        bsr.w   state_stream_transfer_complete_00ff2498
        bra.b   .next_data_block
.data_transfer_done:
        bsr.w   state_stream_vdp_wait_00ff322a
        addq.w  #1,(state_stream_record_word_00ffce78).l
        subq.b  #1,(state_stream_record_count_00ffce7a).l
        tst.w   $26(a0)
        bne.w   .advance_record_count
        jmp     state_stream_callback_00ff34ee

srun_x_state_stream_transfer_handler_end:
        ifne    srun_x_state_stream_transfer_handler_end-$00ff374e
        fail    "SRUN_X state-stream transfer handler size/layout changed"
        endif
