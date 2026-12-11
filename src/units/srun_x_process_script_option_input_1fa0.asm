 ; Process script option input and update its selected entry.
 ; SRUN_X.P [0x1FA0,0x2120). The matched script-record handler
 ; installs this callback and supplies its dimensions and option pointer.
 ; Mailbox and display services remain outside this source.

        org     $00ff1fa0

mailbox_command         equ $00200000
mailbox_pointer         equ $00200006
mailbox_width           equ $0020000a
mailbox_height          equ $0020000c
mailbox_request          equ $0020000e
word_ram_options        equ $00210000
wait_mailbox            equ $00ff3236
transfer_option_data    equ $00ff277e
wait_record_task        equ $00ff2498
publish_option_mode     equ $00ff2a4e
update_option_marker    equ $00ff2120
clear_option_marker     equ $00ff2134
publish_input_action    equ $00ff4348
finish_script_task      equ $00ff2456
option_width            equ $00ffcd8e
option_height           equ $00ffcd90
option_records          equ $00ffcd92
selected_option         equ $00ffced4
controller_input        equ $00ffc3f9
controller_direction    equ $00ffc3fa
input_active            equ $00ffc414

srun_x_process_script_option_input_1fa0:
        ; Request option data and obtain its dimensions.
        move.w  $34(a0),mailbox_request.l
        move.l  #$d0000,mailbox_pointer.l
        bset    #1,mailbox_command.l
        bsr.w   wait_mailbox
        move.w  mailbox_width.l,option_width.l
        move.w  mailbox_height.l,option_height.l
        move.w  $e(a0),d0
        andi.w  #$fff,d0
        lsl.w   #5,d0
        move.w  option_width.l,d2
        move.w  option_height.l,d1
        mulu.w  d2,d1
        lsl.w   #6,d1
        lea.l   word_ram_options.l,a1
        bsr.w   transfer_option_data
        bsr.w   wait_record_task
        ; Save the record position, dimensions and display field.
        move.w  $8(a0),d2
        lsl.w   #3,d2
        lea.l   option_records.l,a1
        move.w  option_width.l,d0
        lsl.w   #1,d0
        move.b  d0,$4(a1,d2.w)
        move.w  option_height.l,d5
        lsl.w   #1,d5
        move.b  d5,$5(a1,d2.w)
        move.w  $a(a0),$2(a1,d2.w)
        move.w  $e(a0),$6(a1,d2.w)
        move.w  #$8000,d0
        move.b  $9(a0),d0
        bsr.w   publish_option_mode
        cmpi.l  #$ffffffff,$3c(a0)
        beq.b   .wait
        clr.w   selected_option.l
        tst.l   $3c(a0)
        beq.b   .show_marker
        movea.l $3c(a0),a1
        move.w  (a1),selected_option.l
.show_marker:
        bsr.w   update_option_marker
.wait:
        bsr.w   wait_record_task
        cmpi.l  #$ffffffff,$3c(a0)
        bne.b   .read_input
        clr.b   input_active.l
        bra.w   finish_script_task
.read_input:
        bsr.w   wait_record_task
        btst    #6,controller_input.l
        bne.b   .confirm
        move.b  controller_direction.l,d0
        btst    #0,d0
        bne.b   .previous
        btst    #1,d0
        bne.b   .next
        rts
.previous:
        bsr.w   clear_option_marker
        move.w  selected_option.l,d0
        subq.w  #1,d0
        bpl.b   .save_previous
        move.w  option_height.l,d0
        subq.w  #1,d0
.save_previous:
        move.w  d0,selected_option.l
        bsr.w   update_option_marker
        move.w  #1,d0
        bra.w   publish_input_action
.next:
        bsr.w   clear_option_marker
        move.w  selected_option.l,d0
        addq.w  #1,d0
        cmp.w   option_height.l,d0
        bne.b   .save_next
        clr.w   d0
.save_next:
        move.w  d0,selected_option.l
        bsr.w   update_option_marker
        move.w  #1,d0
        bra.w   publish_input_action
.confirm:
        move.w  #2,d0
        bsr.w   publish_input_action
        tst.l   $3c(a0)
        beq.b   .close
        movea.l $3c(a0),a1
        move.w  selected_option.l,(a1)
.close:
        move.w  #$8100,d0
        move.b  $9(a0),d0
        bsr.w   publish_option_mode
        bsr.w   wait_record_task
        move.b  #$ff,$2c(a0)
        bsr.w   wait_record_task
        clr.b   input_active.l
        bra.w   finish_script_task
