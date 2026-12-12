; State 5 chooses a record mode and restores the saved caller on frame completion.
; COM_23.P +$9686, COM_24.P +$9686

        org     $00ff9686

set_record_mode         equ     $00ff6018
wait_task               equ     $00ff314a
initialize_action       equ     $00ff9f24
submit_action           equ     $00ff8856
update_frame            equ     $00ff32f8
saved_sequence          equ     $00ffc434
alternate_sequence      equ     $00ff9738

play_scene_action_five:
        movem.l (a7)+,d0
        move.l  d0,$38(a0)
        move.l  choose_mode.l,2(a0)
choose_mode:
        cmpi.b  #0,$7a(a0)
        bne.b   .standard
        cmpi.b  #2,$ffc439.l
        beq.w   .alternate
.standard:
        move.b  #3,$3c(a0)
        bsr.w   set_record_mode
        bsr.w   wait_task
        bsr.w   initialize_action
        move.b  #$38,d0
        bsr.w   submit_action
        bsr.w   wait_task
        bsr.w   update_frame
        bcs.b   .resume
        rts
.resume:
        movea.l saved_sequence.l,a1
        move.l  a1,$34(a0)
        move.w  #$0100,$22(a0)
        movea.l $38(a0),a2
        move.l  a2,2(a0)
        jmp     (a2)

; The alternate path temporarily installs the following sequence data.
.alternate:
        move.b  #1,$3c(a0)
        bsr.w   set_record_mode
        bsr.w   wait_task
        bsr.w   initialize_action
        move.w  #$0100,$22(a0)
        move.l  #alternate_sequence,$34(a0)
        move.b  #$2a,d0
        bsr.w   submit_action
        bsr.w   wait_task
        bsr.w   update_frame
        bcs.b   .resume_alternate
        rts
.resume_alternate:
        movea.l saved_sequence.l,a1
        move.l  a1,$34(a0)
        move.w  #$0100,$22(a0)
        movea.l $38(a0),a2
        move.l  a2,2(a0)
        jmp     (a2)
