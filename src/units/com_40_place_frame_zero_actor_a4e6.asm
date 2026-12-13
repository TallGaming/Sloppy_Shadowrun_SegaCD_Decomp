; Position the actor from the scene template and select frame zero.
; COM_40.P +$A4E6

        org     $00ffa4e6

task_callback              equ     $00ffa504
allocate_task              equ     $00ff3be8
read_actor_template        equ     $00ff43ac
set_grid_position          equ     $00ff4eac
update_display             equ     $00ff3e10

com_40_place_frame_zero_actor_a4e6:
        lea.l     task_callback.l,a1
        bsr.w     allocate_task
        movea.l   a1,a0
        bsr.w     read_actor_template
        bsr.w     set_grid_position
        clr.b     $9(a0)
        bsr.w     update_display
        rts
