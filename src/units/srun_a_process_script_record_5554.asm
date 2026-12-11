; Process the script record registered by SRUN_A +$54D8.
; A0 supplies the task record. Resource and display helpers remain separate.

        org     $00ff5554

prepare_resource        equ $00ff5624
wait_record_task        equ $00ff3250
mirror_word_ram_pair    equ $00ff564a
append_mode_word        equ $00ff42dc
prepare_asset_transfer  equ $00ff5672
setup_descriptor_pair   equ $00ff5710
update_scene_motion     equ $00ff326a
set_record_delay        equ $00ff3246
finish_record_task      equ $00ff320e
scene_position          equ $00ffc49c
record_active           equ $00ffc414

srun_a_process_script_record_5554:
        ; Prepare the resource and publish the initial display mode.
        bsr.w   prepare_resource
        bsr.w   wait_record_task
        bsr.w   mirror_word_ram_pair
        move.w  #3,d0
        bsr.w   append_mode_word
        move.w  #$20,d1
        move.w  #$1400,d2
        move.w  #4,d3
        bsr.w   prepare_asset_transfer
        bsr.w   setup_descriptor_pair
        bsr.w   wait_record_task
        move.w  #$fee0,$a(a0)
        move.w  $a(a0),scene_position.l
        move.w  #$13,d0
        bsr.w   append_mode_word
        move.w  #$18,$26(a0)
        move.w  #$c,$28(a0)
        bsr.w   wait_record_task
        ; Advance the scene until the task timer expires.
        bsr.w   update_scene_motion
        move.w  $a(a0),scene_position.l
        subq.w  #1,$26(a0)
        beq.b   .finish
        rts
.finish:
        move.w  #$14,d0
        bsr.w   append_mode_word
        move.w  $28(a0),d0
        bsr.w   set_record_delay
        bsr.w   update_scene_motion
        move.w  $a(a0),scene_position.l
        bsr.w   wait_record_task
        move.w  #1,d0
        bsr.w   append_mode_word
        clr.w   scene_position.l
        bsr.w   wait_record_task
        clr.b   record_active.l
        bra.w   finish_record_task
