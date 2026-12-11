; Process the script record registered by SRUN_A +$5CC8.
; A0 is the task record. The resource and display helpers remain separate.

        org     $00ff5cfa

update_scene_motion     equ $00ff326a
wait_record_task        equ $00ff3250
setup_record_slot       equ $00ff460e
test_record_ready       equ $00ff4812
append_mode_word        equ $00ff42dc
prepare_resource        equ $00ff5624
mirror_word_ram_pair    equ $00ff564a
prepare_asset_transfer  equ $00ff5672
stage_resource          equ $00ff56be
finish_record_task      equ $00ff320e
record_position         equ $00ffc49e
resource_destination    equ $00ffcdb4
record_slot_base        equ $00ffce8e
resource_index          equ $00ffceac
resource_variant        equ $00ffceaa
record_ready            equ $00ffceb0

srun_a_process_script_record_5cfa:
        ; Update the record position until its initial timer expires.
        bsr.w   update_scene_motion
        move.w  $a(a0),record_position.l
        subq.w  #1,$26(a0)
        beq.b   .prepare
        rts
.prepare:
        movea.l record_slot_base.l,a2
        move.b  #2,d1
        clr.b   d0
        bsr.w   setup_record_slot
        bsr.w   wait_record_task
        bsr.w   test_record_ready
        bcc.w   .load_resource
        rts
.load_resource:
        clr.w   record_position.l
        move.w  #$b,d0
        bsr.w   append_mode_word
        bsr.w   wait_record_task
        lea.l   $42000.l,a2
        move.l  a2,resource_destination.l
        bsr.w   prepare_resource
        bsr.w   wait_record_task
        bsr.w   mirror_word_ram_pair
        move.w  #$20,d1
        move.w  #$1400,d2
        move.w  #4,d3
        bsr.w   prepare_asset_transfer
        bsr.w   stage_resource
        bsr.w   wait_record_task
        ; Resolve the selected resource and prepare its two slots.
        lea.l   $204404.l,a2
        adda.w  resource_index.l,a2
        cmpi.w  #1,resource_variant.l
        bne.b   .resource_selected
        adda.l  #$900,a2
.resource_selected:
        move.b  #0,d0
        move.b  #4,d1
        movem.l a2,-(a7)
        bsr.w   setup_record_slot
        movem.l (a7)+,a2
        adda.l  #$20,a2
        move.b  #1,d0
        move.b  #4,d1
        bsr.w   setup_record_slot
        bsr.w   wait_record_task
        bsr.w   test_record_ready
        bcc.b   .finish
        rts
.finish:
        clr.b   record_ready.l
        bra.w   finish_record_task
