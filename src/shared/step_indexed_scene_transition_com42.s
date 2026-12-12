; COM_42.P +$1528 | 6 mapped registration(s).
; Read the scene command at the record index in +$2C.
; Commands 2 and 3 share a phase loop. Commands 4 and 5 use separate paths.

        org     $00ff1528

apply_step               equ     $00ff163e
prepare_step             equ     $00ff1666
finish_task              equ     $00ff36ac
wait_tick                equ     $00ff36ee
queue_word               equ     $00ff3c7c
scene_flags              equ     $00ffbe9e
scene_commands           equ     $00ffbea0

step_indexed_scene_transition:
        bsr.w   prepare_step
        bsr.w   wait_tick
        bsr.w   apply_step
        bsr.w   wait_tick
        move.w  $8(a0),d0
        bsr.w   queue_word
        bra.w   start_forward

poll_command:
        bsr.w   wait_tick
        move.w  $2c(a0),d0
        lea.l   scene_commands.l,a2
        move.b  0(a2,d0.w),d1
        cmpi.b  #$2,d1
        beq.w   start_reverse
        cmpi.b  #$3,d1
        beq.w   start_reverse
        cmpi.b  #$4,d1
        beq.w   start_forward
        cmpi.b  #$5,d1
        beq.w   single_step
        rts

start_reverse:
        cmpi.w  #$200,$3a(a0)
        beq.w   check_completion

reverse_loop:
        bsr.w   wait_tick
        addi.w  #$20,$3a(a0)
        bsr.w   prepare_step
        bsr.w   wait_tick
        bsr.w   apply_step
        bsr.w   wait_tick
        cmpi.w  #$200,$3a(a0)
        bne.b   reverse_loop

check_completion:
        move.w  $2c(a0),d0
        lea.l   scene_commands.l,a2
        cmpi.b  #$2,0(a2,d0.w)
        beq.b   finish_transition
        clr.b   0(a2,d0.w)
        bra.b   poll_command

finish_transition:
        clr.b   0(a2,d0.w)
        move.w  $8(a0),d0
        andi.w  #$1,d0
        addi.w  #$8700,d0
        bsr.w   queue_word
        bra.w   finish_task

start_forward:
        cmpi.w  #$100,$3a(a0)
        beq.b   clear_command

forward_loop:
        bsr.w   wait_tick
        subi.w  #$20,$3a(a0)
        bsr.w   prepare_step
        bsr.w   wait_tick
        bsr.w   apply_step
        bsr.w   wait_tick
        cmpi.w  #$100,$3a(a0)
        bne.b   forward_loop

clear_command:
        move.w  $2c(a0),d0
        bset.b  d0,scene_flags.l
        lea.l   scene_commands.l,a2
        clr.b   0(a2,d0.w)
        bra.w   poll_command

single_step:
        move.w  #$100,$3a(a0)
        bsr.w   prepare_step
        bsr.w   wait_tick
        bsr.w   apply_step
        bsr.w   wait_tick
        move.w  $2c(a0),d0
        lea.l   scene_commands.l,a2
        clr.b   0(a2,d0.w)
        bra.w   poll_command
