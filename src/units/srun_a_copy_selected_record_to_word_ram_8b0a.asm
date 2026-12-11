 ; Copy the selected record data to the selected Word RAM buffer.
 ; SRUN_A.P [0x8B0A,0x8BF4); the matching record-selection and
 ; buffer-refresh routines use the same selectors and destinations.
 ; The external record and display services remain separate.

        org     $00ff8b0a

start_display_record    equ $00ff9c2c
prepare_record_display  equ $00ff8ce8
set_display_state       equ $00ff8dd2
wait_record_task        equ $00ff3250
select_record           equ $00ff8ed2
finish_record_task      equ $00ff320e
update_buffer_status    equ $00ff8bf4
wait_input_delay        equ $00ff3246
input_confirm           equ $00ffc3f9
input_active            equ $00ffc414
record_number           equ $00ffbd22
record_copy             equ $00ffbd02
record_selector         equ $00ffced4
first_buffer_state      equ $00ffcf50
selected_buffer         equ $00ffcf54
written_record          equ $00ffcf56
buffer_changed          equ $00ffcf4c
record_mode             equ $00ffcfd8
first_word_ram_buffer   equ $0020a400
second_word_ram_buffer  equ $00230000

srun_a_copy_selected_record_to_word_ram_8b0a:
        bsr.w   start_display_record
        bsr.w   prepare_record_display
        move.b  #1,$2c(a0)
        move.w  #3,d1
        bsr.w   set_display_state
        bsr.w   wait_record_task
        bsr.w   select_record
        tst.w   record_selector.l
        bpl.b   .record_selected
        clr.b   input_active.l
        bra.w   finish_record_task
.record_selected:
        ; Clear the selected buffer if its state word is nonzero.
        move.w  selected_buffer.l,d0
        lsl.w   #1,d0
        lea.l   first_buffer_state.l,a2
        tst.w   (a2,d0.w)
        beq.b   .find_record
        lea.l   first_word_ram_buffer.l,a1
        tst.w   selected_buffer.l
        beq.b   .clear_buffer
        lea.l   second_word_ram_buffer.l,a1
.clear_buffer:
        move.w  #$47f,d0
.clear_long:
        clr.l   (a1)+
        dbra    d0,.clear_long
.find_record:
        lea.l   first_word_ram_buffer.l,a1
        tst.w   selected_buffer.l
        beq.b   .record_offset
        lea.l   second_word_ram_buffer.l,a1
.record_offset:
        move.w  record_selector.l,d0
        mulu.w  #$600,d0
        adda.l  d0,a1
        move.w  record_number.l,d0
        addq.w  #1,d0
        move.w  d0,(a1)+
        move.w  #1,record_copy.l
        tst.w   record_mode.l
        beq.b   .copy_record
        move.w  #2,record_copy.l
.copy_record:
        lea.l   record_copy.l,a2
        move.w  #$2fe,d6
.copy_word:
        move.w  (a2)+,(a1)+
        dbra    d6,.copy_word
        move.w  record_selector.l,written_record.l
        move.w  #1,buffer_changed.l
        bsr.w   update_buffer_status
        move.w  #$78,d0
        bsr.w   wait_input_delay
        btst    #6,input_confirm.l
        bne.b   .exit
        bsr.w   wait_record_task
.exit:
        clr.b   input_active.l
        bra.w   finish_record_task
