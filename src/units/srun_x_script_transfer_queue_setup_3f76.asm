; Shadowrun (Sega CD, Compile, 1996) -- SRUN_X script transfer queue setup
;
; Canonical identity: SRUN_X.P [0x3F76, 0x3FF4), LBA 4672
; CPU/load mapping:    Main-CPU 68000; overlay runtime base $FF0000
; Runtime range:      $FF3F76-$FF3FF4
; Entry evidence:     direct BSR.W callers at +0x1C4A and +0x1C58 from the
;                     local script-command handler.
;
; The routine reserves queue callback +0x3FF4, clears local script state,
; stores a $200200-based input cursor, invokes mailbox setup helper +0x427E,
; reads one pair of longwords from $20006C/$200070 and copies that pair 256
; times into $FFD800, then calls local state helper +0x42B2. Script-command and
; mailbox-field meanings remain unverified.

        org     $00ff3f76

script_transfer_callback_00ff3ff4 equ $00ff3ff4
script_transfer_queue_00ff2396 equ $00ff2396
script_transfer_mailbox_setup_00ff427e equ $00ff427e
script_transfer_state_update_00ff42b2 equ $00ff42b2
script_transfer_status_00ffc415 equ $00ffc415
script_transfer_status_00ffc414 equ $00ffc414
script_transfer_state_word_00ffc89e equ $00ffc89e
script_transfer_state_long_00ffc8a0 equ $00ffc8a0
script_transfer_state_long_00ffc8a4 equ $00ffc8a4
script_transfer_input_base  equ $200200
script_transfer_mailbox_control_00200000 equ $200000
script_transfer_mailbox_data_a_0020006c equ $20006c
script_transfer_mailbox_data_b_00200070 equ $200070
script_transfer_work_buffer_00ffd800 equ $00ffd800
script_transfer_input_mask equ $ffff
script_transfer_snapshot_repetitions equ $ff
script_transfer_status_set equ $ff

srun_x_script_transfer_queue_setup:
        lea.l   (script_transfer_callback_00ff3ff4).l,a1
        bsr.w   script_transfer_queue_00ff2396
        bcc.b   .queue_available
        rts
.queue_available:
        move.b  #script_transfer_status_set,(script_transfer_status_00ffc415).l
        move.b  #script_transfer_status_set,(script_transfer_status_00ffc414).l
        clr.w   (script_transfer_state_word_00ffc89e).l
        clr.l   (script_transfer_state_long_00ffc8a0).l
        clr.l   (script_transfer_state_long_00ffc8a4).l
        andi.l  #script_transfer_input_mask,d0
        addi.l  #script_transfer_input_base,d0
        move.l  d0,$30(a1)
        movem.l a0,-(a7)
        movea.l a1,a0
        clr.w   (script_transfer_mailbox_control_00200000).l
        bsr.w   script_transfer_mailbox_setup_00ff427e
        movem.l (a7)+,a0
        lea.l   (script_transfer_work_buffer_00ffd800).l,a2
        move.w  #script_transfer_snapshot_repetitions,d0
        move.l  (script_transfer_mailbox_data_a_0020006c).l,d1
        move.l  (script_transfer_mailbox_data_b_00200070).l,d2
srun_x_script_transfer_snapshot_loop:
        move.l  d1,(a2)+
        move.l  d2,(a2)+
        dbra    d0,srun_x_script_transfer_snapshot_loop
        bsr.w   script_transfer_state_update_00ff42b2
        clr.w   $ffcdb2.l
        rts

srun_x_script_transfer_queue_setup_end:
        ifne    srun_x_script_transfer_queue_setup_end-$00ff3ff4
        fail    "SRUN_X script transfer queue setup size/layout changed"
        endif
