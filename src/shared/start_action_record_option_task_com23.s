; Link the option task to its parent. Mark the parent busy during selection.
; COM_23.P +$60A2

        org     $00ff60a2

option_task                equ     $00ff60ce
allocate_task              equ     $00ff3064
prepare_display_slot       equ     $00ff6d72
setup_option_task          equ     $00ff2e3a

start_action_record_option_task_com23:
        lea.l     option_task.l,a1
        bsr.w     allocate_task
        bcc.b     initialize_task
        rts

initialize_task:
        move.l    a0,$30(a1)
        move.b    #$ff,$2c(a0)
        bsr.w     prepare_display_slot
        movem.l   a0-a1,-(a7)
        movea.l   a1,a0
        bsr.w     setup_option_task
        movem.l   (a7)+,a0-a1
        rts
