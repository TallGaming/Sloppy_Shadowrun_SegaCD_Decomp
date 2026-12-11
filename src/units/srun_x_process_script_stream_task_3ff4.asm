 ; Process a script-stream task and its command words.
 ; SRUN_X.P [0x3FF4,0x41F4). The matched script-transfer setup
 ; installs this callback and supplies its stream and record fields.
 ; Command meanings and the called services remain unproved.

        org     $00ff3ff4

prepare_stream          equ $00ff4246
wait_record_task        equ $00ff2498
publish_script_mode     equ $00ff2a4e
transfer_script_words   equ $00ff277e
wait_script_delay       equ $00ff2480
prepare_script_wait     equ $00ff41f4
prepare_record_mailbox  equ $00ff427e
finish_script_task      equ $00ff2456
script_rate             equ $00ffbd2c
script_parameter        equ $00ffc3bc
controller_input        equ $00ffc3f9
script_display_a        equ $00ffcdac
script_display_b        equ $00ffcdae
script_display_c        equ $00ffcdaf
script_display_d        equ $00ffcdb0
script_result           equ $00ffcdb2
word_ram_stream         equ $00210000

srun_x_process_script_stream_task_3ff4:
        ; Initialize the stream cursor, counters and display fields.
        bsr.w   prepare_stream
        move.l  #word_ram_stream,$3c(a0)
        clr.w   $28(a0)
        move.w  #3,$26(a0)
        move.w  script_rate.l,$2a(a0)
        move.b  #$ff,$2c(a0)
        move.w  #$c986,script_display_a.l
        move.b  #$20,script_display_b.l
        move.b  #6,script_display_c.l
        move.w  #$e4c0,script_display_d.l
        move.w  #$8003,d0
        move.w  d0,$1a(a0)
        clr.w   $1c(a0)
        bsr.w   wait_record_task
.resume:
        move.l  #.read_command,$2(a0)
.read_command:
        movea.l $30(a0),a1
.next_word:
        move.w  (a1)+,d0
        bmi.w   .signed_word
        ; Dispatch the command byte; ignore other positive words.
        move.w  d0,d1
        lsr.w   #8,d1
        cmpi.b  #$21,d1
        beq.w   .restart
        cmpi.b  #$d,d1
        beq.w   .align_cursor
        cmpi.b  #$24,d1
        beq.w   .wait_choice
        cmpi.b  #$23,d1
        beq.w   .wait_finish
        cmpi.b  #$63,d1
        beq.w   .set_parameter
        bne.b   .next_word
.set_parameter:
        andi.w  #$ff,d0
        lsr.w   #4,d0
        move.b  d0,script_parameter.l
        bra.b   .next_word
.signed_word:
        move.l  a1,$30(a0)
        tst.w   $1c(a0)
        bne.b   .transfer
        move.w  #1,$1c(a0)
        move.w  $1a(a0),d0
        bsr.w   publish_script_mode
        bsr.w   wait_record_task
.transfer:
        btst    #6,controller_input.l
        beq.b   .set_transfer
        clr.w   $2a(a0)
.set_transfer:
        movea.l $3c(a0),a1
        addi.l  #$80,$3c(a0)
        move.w  $28(a0),d0
        move.w  #$9800,d1
        add.w   d1,d0
        addi.w  #$80,$28(a0)
        andi.w  #$1f80,$28(a0)
        move.w  #$40,d1
        tst.w   $2a(a0)
        bne.b   .timed_transfer
        ; Combine consecutive signed words into one transfer.
        movea.l $30(a0),a2
.scan_signed:
        tst.w   (a2)+
        bpl.b   .transfer_combined
        addi.w  #$40,d1
        addi.w  #$80,$28(a0)
        andi.w  #$1f80,$28(a0)
        addi.l  #$80,$3c(a0)
        bra.b   .scan_signed
.transfer_combined:
        subq.l  #2,a2
        move.l  a2,$30(a0)
        bsr.w   transfer_script_words
        bra.w   .resume
.timed_transfer:
        bsr.w   transfer_script_words
        move.w  $2a(a0),d0
        bsr.w   wait_script_delay
        btst    #6,controller_input.l
        beq.b   .finish_delay
        clr.w   $2a(a0)
.finish_delay:
        bsr.w   wait_record_task
        bra.w   .resume
.align_cursor:
        move.l  a1,$30(a0)
        move.w  $28(a0),d0
        andi.w  #$780,d0
        beq.w   .resume
        andi.w  #$1800,$28(a0)
        addi.w  #$800,$28(a0)
        andi.w  #$1800,$28(a0)
        bra.w   .resume
.wait_choice:
        move.l  a1,$30(a0)
        move.w  script_rate.l,$2a(a0)
        bsr.w   prepare_script_wait
.choice_input:
        bsr.w   wait_record_task
        move.b  controller_input.l,d0
        btst    #6,d0
        bne.b   .continue_stream
        btst    #4,d0
        bne.w   .cancel
        rts
.continue_stream:
        move.b  #0,$2d(a0)
        bsr.w   prepare_record_mailbox
        bsr.w   wait_record_task
        move.b  #$ff,$2c(a0)
        bsr.w   prepare_stream
        bsr.w   wait_record_task
        move.w  #3,$26(a0)
        clr.w   $28(a0)
        bra.w   .resume
.wait_finish:
        bsr.w   wait_record_task
        move.b  controller_input.l,d0
        btst    #6,d0
        bne.b   .finish
        btst    #4,d0
        bne.w   .cancel
        rts
.cancel:
        move.b  #0,$2d(a0)
.finish:
        move.w  #$8103,d0
        bsr.w   publish_script_mode
        bsr.w   wait_record_task
        move.w  #$ffff,script_result.l
        bra.w   finish_script_task
.restart:
        bra.w   .resume
