; Shadowrun (Sega CD, Compile, 1996) -- SRUN_X state random callback gate
;
; Canonical identity: SRUN_X.P [0x38FE, 0x3938), LBA 4672
; CPU/load mapping:    Main-CPU 68000; overlay runtime base $FF0000
; Runtime range:      $FF38FE-$FF3938
; Entry evidence:     indexed jump-table entry 2 at file offset 0x0584, in the
;                     three-longword table [0x057C,0x0588). Dispatchers at
;                     +0x1B86 and +0x1B94 select from this table by D0.
;
; The routine clears $FFC022, steps local state through +0x2D16, and tests bit
; 0 of the returned word. On the zero path it sets $FFC022 and submits callback
; code at +0x3938 to queue manager +0x2396. If submission succeeds it sets
; status bytes $FFC414 and $FFC415. The state gate and callback meanings remain
; unverified; runtime behavior was not observed.

        org     $00ff38fe

state_gate_word_00ffc022      equ $00ffc022
state_step_00ff2d16           equ $00ff2d16
state_callback_00ff3938       equ $00ff3938
state_callback_queue_00ff2396 equ $00ff2396
state_status_00ffc414         equ $00ffc414
state_status_00ffc415         equ $00ffc415
state_random_test_mask        equ $1
state_gate_set_value          equ 1
state_status_set              equ $ff

srun_x_state_random_callback_gate:
        clr.w   (state_gate_word_00ffc022).l
        bsr.w   state_step_00ff2d16
        andi.w  #state_random_test_mask,d0
        beq.b   .enqueue_callback
        rts
.enqueue_callback:
        move.w  #state_gate_set_value,(state_gate_word_00ffc022).l
        lea.l   (state_callback_00ff3938).l,a1
        bsr.w   state_callback_queue_00ff2396
        bcc.b   .queued
        rts
.queued:
        move.b  #state_status_set,(state_status_00ffc414).l
        move.b  #state_status_set,(state_status_00ffc415).l
        rts

srun_x_state_random_callback_gate_end:
        ifne    srun_x_state_random_callback_gate_end-$00ff3938
        fail    "SRUN_X state random callback gate size/layout changed"
        endif
