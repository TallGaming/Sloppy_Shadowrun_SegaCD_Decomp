; Shadowrun (Sega CD, Compile, 1996) -- SRUN_X state stream task setup
;
; Canonical identity: SRUN_X.P [0x3494, 0x34EA), LBA 4672
; CPU/load mapping:    Main-CPU 68000; overlay runtime base $FF0000
; Runtime range:      $FF3494-$FF34EA
; Entry evidence:     indexed jump-table entry 0 at file offset 0x057C, in the
;                     three-longword table [0x057C,0x0588). Dispatchers at
;                     +0x1B86 and +0x1B94 select from this table by D0.
;
; The routine asks queue manager +0x2396 for a slot using callback +0x34EA.
; If no slot is available it clears the base record at $FFD000 and marks its
; first word $C000. It then installs callback +0x34EA, sets two status bytes,
; clears a queue field, and sets the stream cursor at $FF3D6E. The state
; parameter and queue-field meanings remain unknown.

        org     $00ff3494

state_stream_callback_00ff34ea equ $00ff34ea
state_queue_reserve_00ff2396  equ $00ff2396
state_queue_clear_00ff2456   equ $00ff2456
state_queue_base_00ffd000    equ $00ffd000
state_stream_cursor_00ff3d6e equ $00ff3d6e
state_status_00ffc415        equ $00ffc415
state_status_00ffc414        equ $00ffc414
state_queue_fallback_status  equ $c000
state_status_set             equ $ff

srun_x_state_stream_task_setup:
        lea.l   (state_stream_callback_00ff34ea).l,a1
        bsr.w   state_queue_reserve_00ff2396
        bcc.b   .queue_available
        lea.l   (state_queue_base_00ffd000).l,a0
        bsr.w   state_queue_clear_00ff2456
        move.w  #state_queue_fallback_status,$0(a0)
        bra.b   .initialize_queue_record
.queue_available:
        movea.l a1,a0
.initialize_queue_record:
        move.l  #state_stream_callback_00ff34ea,$2(a0)
        move.b  #state_status_set,(state_status_00ffc415).l
        move.b  #state_status_set,(state_status_00ffc414).l
        clr.w   $28(a0)
        andi.l  #$ffff,d0
        addi.l  #$200200,d0
        move.l  d0,$3c(a0)
        move.l  #state_stream_cursor_00ff3d6e,$3c(a0)
        rts

srun_x_state_stream_task_setup_end:
        ifne    srun_x_state_stream_task_setup_end-$00ff34ea
        fail    "SRUN_X state stream task setup size/layout changed"
        endif
