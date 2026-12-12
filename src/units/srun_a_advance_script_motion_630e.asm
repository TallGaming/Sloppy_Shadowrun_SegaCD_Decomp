; The callback installed at +$62CC publishes scene motion until the task timer expires.
; SRUN_A.P +$630E

        org     $00ff630e

advance_motion          equ     $00ff326a
motion_position         equ     $00ffc49c
queue_command           equ     $00ff42dc
set_timer               equ     $00ff3246
wait_task               equ     $00ff3250
finish_task             equ     $00ff320e

srun_a_advance_script_motion_630e:
        bsr.w   advance_motion
        move.w  $a(a0),motion_position.l
        subq.w  #1,$26(a0)
        beq.b   .timed_phase
        rts

; The second interval comes from the task. Clear the position
; before releasing the script wait flag.
.timed_phase:
        move.w  #$12,d0
        bsr.w   queue_command
        move.w  $28(a0),d0
        bsr.w   set_timer
        bsr.w   advance_motion
        move.w  $a(a0),motion_position.l
        bsr.w   wait_task
        move.w  #$15,d0
        bsr.w   queue_command
        clr.w   motion_position.l
        bsr.w   wait_task
        clr.b   $ffc414.l
        bra.w   finish_task
