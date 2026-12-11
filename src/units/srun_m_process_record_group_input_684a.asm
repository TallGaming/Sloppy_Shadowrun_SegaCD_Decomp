 ; Process input for the selected record group.
 ; SRUN_M.PRG [0x683A,0x68D6); callback entry $684A.
 ; Matched record-selection code reads the same group and state words.
 ; Input values and the called display services remain unclassified.

        org     $00ff683a

end_record_task         equ $00ff52f2
wait_record_task        equ $00ff5334
publish_record_mode     equ $00ff58ea
publish_input_action    equ $00ff6330
show_record_group       equ $00ff68d6
check_record_group      equ $00ff68fc
input_confirm           equ $00ffc3f9
input_direction         equ $00ffc3fa
input_active            equ $00ffc414
first_group_state       equ $00ffcf50
second_group_state      equ $00ffcf52
selected_group          equ $00ffcf54

record_group_finish:
        clr.b   input_active.l
        bra.w   end_record_task
record_group_wait:
        bsr.w   wait_record_task
        rts
srun_m_process_record_group_input_684a:
        move.w  #$21,d0
        bsr.w   publish_record_mode
        clr.w   d1
        bsr.w   show_record_group
        move.w  #1,d1
        bsr.w   show_record_group
        bsr.w   wait_record_task
        btst    #6,input_confirm.l
        bne.b   record_group_confirm
        move.b  input_direction.l,d0
        btst    #2,d0
        bne.b   record_group_toggle
        btst    #3,d0
        bne.b   record_group_toggle
        rts
record_group_toggle:
        move.w  #1,d0
        bsr.w   publish_input_action
        eori.w  #1,selected_group.l
        rts
record_group_confirm:
        move.w  #2,d0
        bsr.w   publish_input_action
        tst.w   selected_group.l
        bne.w   record_group_second_group
        cmpi.w  #1,first_group_state.l
        bne.b   record_group_finish
        clr.w   d1
        bsr.w   check_record_group
        bcc.b   record_group_finish
        bra.b   record_group_wait
record_group_second_group:
        cmpi.w  #1,second_group_state.l
        bne.w   record_group_finish
        move.w  #1,d1
        bsr.w   check_record_group
        bcc.w   record_group_finish
        bra.w   record_group_wait
