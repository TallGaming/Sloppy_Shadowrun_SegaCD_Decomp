; Advance an overlay-local script record through its state choices.
; SRUN_A.P [0xA3A6,0xA4F4); 334 bytes. The matched script service
; wrapper registers this callback and transfers the selected fields.
; Helper internals, input bounds and runtime behavior remain unproved.

        org     $00ffa3a6

wait_task_tick         equ $00ff3250
end_record_task        equ $00ff320e
emit_script_event      equ $00ff42dc
prepare_state_a4f4     equ $00ffa4f4
prepare_state_a512     equ $00ffa512
prepare_state_a5ae     equ $00ffa5ae
refresh_state_a69e     equ $00ffa69e
refresh_state_a73e     equ $00ffa73e
refresh_state_a6c8     equ $00ffa6c8
update_state_a5ba      equ $00ffa5ba
update_state_a5e4      equ $00ffa5e4
update_state_a692      equ $00ffa692
update_state_a716      equ $00ffa716
finalize_state_a896    equ $00ffa896

srun_a_process_script_record_state_a3a6:
        bsr.w   prepare_state_a4f4
        bsr.w   wait_task_tick
        bsr.w   prepare_state_a512
        bsr.w   wait_task_tick
        bsr.w   prepare_state_a5ae
.reset_state:
        move.w  #0,$44(a0)
        clr.w   $46(a0)
        move.w  $ffceca.l,$42(a0)
        bsr.w   refresh_state_a69e
        bsr.w   wait_task_tick
        bsr.w   refresh_state_a73e
        bsr.w   refresh_state_a6c8
        cmpi.w  #2,$ffbfe6.l
        bne.b   .check_selection
        tst.b   $ffc044.l
        bne.w   .special_result
.check_selection:
        cmpi.w  #5,$ffbfe6.l
        bcs.b   .update_selection
        move.w  $ffbfe6.l,d0
        subq.w  #5,d0
        move.w  d0,$ffced4.l
        bra.w   .select_script
.update_selection:
        move.w  #1,$44(a0)
        move.w  #1,$46(a0)
        bsr.w   update_state_a5ba
        bsr.w   wait_task_tick
        bsr.w   update_state_a5e4
        bsr.w   wait_task_tick
        bsr.w   update_state_a692
        bsr.w   wait_task_tick
        bsr.w   refresh_state_a73e
        tst.b   $2d(a0)
        beq.b   .complete_selection
        move.w  #$8101,d0
        bsr.w   emit_script_event
        bsr.w   wait_task_tick
        bra.w   .reset_state
.complete_selection:
        bsr.w   update_state_a716
        move.w  #$8101,d0
        bsr.w   emit_script_event
        bsr.w   wait_task_tick
        move.w  #$8100,d0
        bsr.w   emit_script_event
        move.b  #$ff,$2c(a0)
        bsr.w   wait_task_tick
        bsr.w   finalize_state_a896
        clr.b   $ffc414.l
        bra.w   end_record_task

; Resolve the chosen script offset against the shared script base.
.select_script:
        move.w  #$8100,d0
        bsr.w   emit_script_event
        move.b  #$ff,$2c(a0)
        bsr.w   wait_task_tick
        move.w  $ffced4.l,d0
        lsl.w   #1,d0
        lea     $ffcf44.l,a1
        move.w  (a1,d0.w),d0
        andi.l  #$ffff,d0
        addi.l  #$210000,d0
        move.l  d0,$ffc40c.l
        clr.b   $ffc414.l
        bra.w   end_record_task

; The special path supplies its script offset from the local state.
.special_result:
        clr.b   $ffc044.l
        move.w  #$8100,d0
        bsr.w   emit_script_event
        move.b  #$ff,$2c(a0)
        bsr.w   wait_task_tick
        clr.b   $ffc414.l
        move.w  $ffc046.l,d0
        andi.l  #$ffff,d0
        addi.l  #$210000,d0
        move.l  d0,$ffc40c.l
        bra.w   end_record_task
