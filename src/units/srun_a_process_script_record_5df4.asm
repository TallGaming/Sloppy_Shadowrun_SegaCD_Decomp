; Process the script record registered by SRUN_A +$5DC6.
; A0 is the task record. Referenced resource and display helpers are separate.

        org     $00ff5df4

transfer_indexed_asset  equ $00ff5ea0
setup_record_slot       equ $00ff460e
wait_record_task        equ $00ff3250
mix_seed                equ $00ff45a4
publish_state           equ $00ff4d22
copy_display_slot       equ $00ff47bc
set_record_delay        equ $00ff3246
record_slot_base        equ $00ffce8e
record_ready            equ $00ffceb0

srun_a_process_script_record_5df4:
        bsr.w   transfer_indexed_asset
        movea.l record_slot_base.l,a2
        adda.l  $3c(a0),a2
        clr.b   d0
        move.b  #4,d1
        bsr.w   setup_record_slot
.tick:
        bsr.w   wait_record_task
        bsr.w   transfer_indexed_asset
        subq.w  #1,$22(a0)
        bne.b   .countdown
        bsr.w   mix_seed
        andi.w  #$1f,d0
        addi.w  #$20,d0
        move.w  d0,$22(a0)
        bra.b   .show_slots
.countdown:
        subq.w  #1,$26(a0)
        bne.b   .tick
        clr.b   record_ready.l
.idle:
        bsr.w   wait_record_task
        bsr.w   transfer_indexed_asset
        bra.b   .idle
.show_slots:
        ; Publish three display slots with their original delays.
        move.w  #$3a,d0
        bsr.w   publish_state
        movea.l record_slot_base.l,a2
        clr.b   d0
        bsr.w   copy_display_slot
        move.w  #4,d0
        bsr.w   set_record_delay
        bsr.w   wait_record_task
        movea.l record_slot_base.l,a2
        adda.l  #$20,a2
        clr.b   d0
        bsr.w   copy_display_slot
        move.w  #2,d0
        bsr.w   set_record_delay
        bsr.w   wait_record_task
        movea.l record_slot_base.l,a2
        adda.l  $3c(a0),a2
        clr.b   d0
        bsr.w   copy_display_slot
        move.w  #4,d0
        bsr.w   set_record_delay
        bsr.w   wait_record_task
        bra.w   .tick
