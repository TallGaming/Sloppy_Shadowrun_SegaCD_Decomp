; Shadowrun (Sega CD, Compile, 1996) -- SRUN_X state callback enqueue
;
; Canonical identity: SRUN_X.P [0x34FA, 0x352C), LBA 4672
; CPU/load mapping:    Main-CPU 68000; overlay runtime base $FF0000
; Runtime range:      $FF34FA-$FF352C
; Entry evidence:     pointer records in the state stream beginning at file
;                     offset 0x3D6E contain $00FF34FA. The engine initializes
;                     its cursor to $FF3D6E at +0x34E0 and dispatches callback
;                     pointers through +0x34EE.
;
; The routine asks +0x2396 to reserve and initialize a local queue record for
; callback code at +0x352C. On the helper's clear-carry path it sets two global
; status bytes, stores the high byte of D0 at $FFCE76, and stores its low byte
; in the returned record at $26(A1). The queued fields' meanings are unknown.

        org     $00ff34fa

state_queue_callback_00ff352c  equ $00ff352c
state_queue_reserve_00ff2396    equ $00ff2396
state_queue_status_00ffc415    equ $00ffc415
state_queue_status_00ffc414    equ $00ffc414
state_queue_command_00ffce76   equ $00ffce76
state_queue_status_value       equ $ff
state_queue_command_mask       equ $ff

srun_x_state_callback_enqueue:
        lea.l   (state_queue_callback_00ff352c).l,a1
        bsr.w   state_queue_reserve_00ff2396
        bcc.b   .queue_ready
        rts
.queue_ready:
        move.b  #state_queue_status_value,(state_queue_status_00ffc415).l
        move.b  #state_queue_status_value,(state_queue_status_00ffc414).l
        move.w  d0,d1
        lsr.w   #8,d0
        andi.w  #state_queue_command_mask,d1
        move.w  d0,(state_queue_command_00ffce76).l
        move.w  d1,$26(a1)
        rts

srun_x_state_callback_enqueue_end:
        ifne    srun_x_state_callback_enqueue_end-$00ff352c
        fail    "SRUN_X state callback enqueue size/layout changed"
        endif
