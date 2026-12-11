; Process scene record states in COM_53/54/74.
; COM_53.P [0xA29A,0xA410); 374 bytes in three overlays.
; The matched scene-record initializer supplies this callback and its
; descriptor fields. External helpers and record data remain separate.

        org     $00ffa29a

wait_task_tick                  equ $00ff36ee
update_record_frame             equ $00ff38fc
prepare_record_mode             equ $00ff648a
prepare_scene_selection         equ $00ff6358
restore_scene_selection         equ $00ff639e
finish_scene_selection          equ $00ff6362
start_record_option_task        equ $00ff6514
prepare_record_direction        equ $00ff64d2
local_select_helper             equ process_scene_record_state_task_com53+$220
local_wait_helper               equ process_scene_record_state_task_com53+$4ca
local_state_four                equ process_scene_record_state_task_com53+$176
local_state_five                equ process_scene_record_state_task_com53+$1d0
local_state_seven               equ process_scene_record_state_task_com53+$b1c

process_scene_record_state_task_com53:
        tst.b   $7a(a0)
        bne.b   .update
        move.b  $75(a0),$ffc6ee.l
        move.b  $76(a0),$ffc6ef.l
.update:
        cmpi.b  #1,$7a(a0)
        clr.b   $7c(a0)
        bsr.w   update_record_frame
        bsr.w   wait_task_tick
        move.b  $7c(a0),d0
        cmpi.b  #1,d0
        beq.w   .state_one
        cmpi.b  #2,d0
        beq.w   .state_two
        cmpi.b  #3,d0
        beq.w   .state_three
        cmpi.b  #4,d0
        beq.w   .state_four
        cmpi.b  #5,d0
        beq.w   .state_five
        cmpi.b  #6,d0
        beq.w   .state_six
        cmpi.b  #7,d0
        beq.w   .state_seven

; Stop the active record when either of its two value bytes reaches zero.
        tst.b   $74(a0)
        beq.b   .finish_active
        tst.b   $73(a0)
        beq.b   .finish_active
        rts
.finish_active:
        bset.b  #5,$7(a0)
        move.b  #4,$3c(a0)
        bsr.w   prepare_record_mode
        bsr.w   wait_task_tick
        move.b  $33(a0),$9(a0)
        bsr.w   update_record_frame
        subq.w  #1,$ffc532.l
        bsr.w   wait_task_tick
        clr.b   $7c(a0)
        rts

; State one runs the selection helpers and restores the saved fields.
.state_one:
        move.b  $75(a0),$ffc4ce.l
        move.b  $76(a0),$ffc4cf.l
        bsr.w   prepare_scene_selection
        clr.w   $ffc546.l
        bsr.w   local_select_helper
        tst.w   $ffc546.l
        beq.b   .selection_done
        move.b  $ffc4ce.l,$75(a0)
        move.b  $ffc4cf.l,$76(a0)
        bsr.w   restore_scene_selection
.selection_done:
        bsr.w   finish_scene_selection
        move.b  $31(a0),d0
        addq.b  #1,d0
        move.b  d0,$9(a0)
        bra.w   process_scene_record_state_task_com53
.state_two:
        bsr.w   start_record_option_task
.option_wait:
        bsr.w   wait_task_tick
        tst.b   $2c(a0)
        beq.b   .option_done
        rts
.option_done:
        clr.b   $7c(a0)
        bra.w   process_scene_record_state_task_com53
.state_three:
        clr.w   $ffc546.l
        clr.w   $ffc4c4.l
        clr.w   $2c(a0)
        bsr.w   local_wait_helper
.state_three_wait:
        bsr.w   wait_task_tick
        tst.b   $2c(a0)
        beq.b   .state_three_done
        rts
.state_three_done:
        move.b  #$ff,$2d(a0)
        bsr.w   wait_task_tick
        clr.w   $2c(a0)
        bra.w   process_scene_record_state_task_com53
.state_four:
        bsr.w   local_state_four
        bra.w   process_scene_record_state_task_com53
.state_five:
        bsr.w   local_state_five
        bra.w   process_scene_record_state_task_com53
.state_seven:
        bsr.w   local_state_seven
        bra.w   process_scene_record_state_task_com53
.state_six:
        move.b  $30(a0),d0
        andi.b  #$fe,d0
        move.b  d0,$30(a0)
        move.b  d0,d1
        lsr.b   #1,d1
        add.b   d1,d0
        move.b  d0,$31(a0)
        addq.b  #1,d0
        move.b  d0,$9(a0)
        clr.b   $3c(a0)
        bsr.w   prepare_record_direction
        bra.w   process_scene_record_state_task_com53
