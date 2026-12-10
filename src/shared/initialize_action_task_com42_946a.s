; Initialize a record-action task for COM_42.
; COM_42.P [0x946A,0x94BA); 80 bytes in 3 game images.
; Select an acting or target record and set the task values. Save the
; old task callback and install the indicated callback address. The
; callback target remains unclassified and outside this source.

        org     $00ff946a

acting_record                  equ     $00ffc4ba
target_record                  equ     $00ffc4c0
saved_task_callback            equ     $00ffc534
action_record_selector         equ     $00ffc538
unclassified_action_callback   equ     $00ff94c4
read_action_record_value       equ     $00ff3960
continue_action_task           equ     $00ff38fc

initialize_action_task_com42_946a:
        ; Select the action record.
        movea.l   acting_record.l,a1
        tst.b     action_record_selector.l
        bne.b     initialize_action_task_com42_946a_read_selected_record
        movea.l   target_record.l,a1
initialize_action_task_com42_946a_read_selected_record:
        ; Read the selected record value.
        bsr.w     read_action_record_value
        lsr.w     #$1,d0
        move.b    d0,$30(a0)
        lsr.w     #$1,d0
        clr.w     d1
        move.b    $32(a0),d1
        mulu.w    d1,d0
        add.b     $33(a0),d0
        move.b    d0,$31(a0)
        move.b    d0,$9(a0)
        move.l    $34(a0),saved_task_callback.l
        ; Install the replacement task callback.
        move.l    #unclassified_action_callback,$34(a0)
        move.w    #$100,$22(a0)
        bsr.w     continue_action_task
        rts

initialize_action_task_com42_946a_end:
        ifne    initialize_action_task_com42_946a_end-initialize_action_task_com42_946a-$50
        fail    "initialize_action_task_com42_946a size changed"
        endif
