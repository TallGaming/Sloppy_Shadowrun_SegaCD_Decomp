 ; Process the direction and confirmation input for a script choice.
 ; SRUN_X.P [0x37DA,0x3830). The matched script queue initializer
 ; installs this callback and provides the choice data pointer.
 ; The meaning of individual choice values remains unproved.

        org     $00ff37da

update_input_state      equ $00ff25ea
finish_script_task      equ $00ff2456
controller_input        equ $00ffc3f9

srun_x_process_script_choice_input_37da:
        bsr.w   update_input_state
        move.b  controller_input.l,d0
        btst    #6,d0
        bne.b   .confirm
        andi.b  #$f,d0
        bne.b   .choose
        rts
.choose:
        ; Select one of four eight-byte choice records.
        movea.l $3c(a0),a2
        lsr.b   #1,d0
        bcs.b   .read_choice
        addq.l  #8,a2
        lsr.b   #1,d0
        bcs.b   .read_choice
        addq.l  #8,a2
        lsr.b   #1,d0
        bcs.b   .read_choice
        addq.l  #8,a2
.read_choice:
        cmpi.w  #$ffff,(a2)
        beq.b   .return
        move.w  (a2)+,$a(a0)
        move.w  (a2)+,$e(a0)
        move.l  (a2),$26(a0)
.return:
        rts
.confirm:
        movea.l $30(a0),a1
        movea.l $26(a0),a2
        move.l  a2,$3c(a1)
        clr.b   $2d(a1)
        bra.w   finish_script_task
