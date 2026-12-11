; Process the script record registered by SRUN_A +$618C.
; A0 supplies the task record. The frame-transfer helper remains separate.

        org     $00ff61dc

wait_record_task        equ $00ff3250
transfer_frame          equ $00ff3536
copy_display_slot       equ $00ff47bc
append_mode_word        equ $00ff42dc
set_record_delay        equ $00ff3238
publish_state           equ $00ff4d22
finish_record_task      equ $00ff320e
display_position        equ $00ffceb4
display_size            equ $00ffceb6
display_attributes      equ $00ffceb8
display_counter         equ $00ffcffc
record_ready            equ $00ffceb0
record_active           equ $00ffc414

srun_a_process_script_record_61dc:
        ; Read the resource header and transfer its first frame.
        bsr.w   wait_record_task
        lea.l   $220000.l,a1
        move.w  (a1)+,d0
        move.w  (a1)+,d1
        move.w  (a1)+,d0
        move.w  #$5000,d0
        movem.l d1/a1,-(a7)
        move.w  #$780,d1
        bsr.w   transfer_frame
        movem.l (a7)+,d1/a1
        adda.w  d1,a1
        movea.l a1,a2
        move.b  #1,d0
        bsr.w   copy_display_slot
        move.w  $1e(a0),d0
        move.w  $20(a0),d1
        lsl.w   #7,d1
        lsl.w   #1,d0
        add.w   d1,d0
        addi.w  #$c000,d0
        move.w  d0,display_position.l
        clr.w   display_counter.l
        move.w  #$a0c,display_size.l
        move.w  #$a280,display_attributes.l
        move.w  #$8300,d0
        bsr.w   append_mode_word
        move.b  #$ff,record_ready.l
        bsr.w   wait_record_task
        move.w  #$1e,d0
        bsr.w   set_record_delay
        bsr.w   wait_record_task
        clr.b   record_active.l
        move.w  #$2c,d0
        bsr.w   publish_state
        bsr.w   wait_record_task
        ; Alternate the frame while the record remains ready.
        tst.b   record_ready.l
        beq.b   .finish
        lea.l   $220f06.l,a1
        eori.w  #1,$2c(a0)
        beq.b   .transfer
        lea.l   $221e06.l,a1
.transfer:
        move.w  #$5000,d0
        move.w  #$780,d1
        bra.w   transfer_frame
.finish:
        move.b  #$ff,record_active.l
        lea.l   $220006.l,a1
        move.w  #$5000,d0
        move.w  #$780,d1
        bsr.w   transfer_frame
        move.w  #$1e,d0
        bsr.w   set_record_delay
        bsr.w   wait_record_task
        move.w  #$8400,d0
        bsr.w   append_mode_word
        clr.b   record_active.l
        bra.w   finish_record_task
