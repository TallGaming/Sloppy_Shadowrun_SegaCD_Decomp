; Position the actor from the scene template and select frame zero.
; COM_22.P +$A6FC

        org     $00ffa6fc

task_callback              equ     $00ffa71a
allocate_task              equ     $00ff3be8
read_actor_template        equ     $00ff43ac
set_grid_position          equ     $00ff4eac
update_display             equ     $00ff3e10

com_22_place_frame_zero_actor_a6fc:
        lea.l     task_callback.l,a1
        bsr.w     allocate_task
        movea.l   a1,a0
        bsr.w     read_actor_template
        bsr.w     set_grid_position
        clr.b     $9(a0)
        bsr.w     update_display
        rts
