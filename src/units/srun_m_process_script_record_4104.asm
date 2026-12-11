; Process the script record registered by SRUN_M +$409C.
; A0 supplies the task record; display and delay helpers remain separate.

        org     $00ff4104

wait_record_task        equ $00ff5334
copy_display_slot       equ $00ff5dca
set_record_delay        equ $00ff531c
finish_record_task      equ $00ff52f2
record_slot_base        equ $00ffce8e
display_attribute       equ $00ffc932
display_position        equ $00ffc930
first_position          equ $00ffc44e
second_position         equ $00ffc446
record_active           equ $00ffc414

srun_m_process_script_record_4104:
.update:
        bsr.w   wait_record_task
        movea.l record_slot_base.l,a2
        adda.l  #$a0,a2
        clr.b   d0
        bsr.w   copy_display_slot
        move.w  #$8109,display_attribute.l
        move.w  $1e(a0),display_position.l
        bsr.w   wait_record_task
        subq.w  #1,$28(a0)
        beq.b   .finish
        addq.w  #2,$1e(a0)
        bra.b   .update
.finish:
        move.w  #$23,d0
        bsr.w   set_record_delay
        bsr.w   wait_record_task
        move.w  #$54,d0
        bsr.w   set_record_delay
        ; Publish the high words of the two updated positions.
        move.l  $a(a0),d0
        add.l   $12(a0),d0
        move.l  d0,$a(a0)
        swap    d0
        move.w  d0,first_position.l
        move.l  $e(a0),d0
        sub.l   $12(a0),d0
        move.l  d0,$e(a0)
        swap    d0
        move.w  d0,second_position.l
        bsr.w   wait_record_task
        clr.b   record_active.l
        bra.w   finish_record_task
