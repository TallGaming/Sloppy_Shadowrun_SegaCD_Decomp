; Position the actor from the scene template and select frame zero.
; COM_30.P +$A4F6

        org     $00ffa4f6

task_callback              equ     $00ffa514
allocate_task              equ     $00ff3be8
read_actor_template        equ     $00ff43ac
set_grid_position          equ     $00ff4eac
update_display             equ     $00ff3e10

com_30_place_frame_zero_actor_a4f6:
        lea.l     task_callback.l,a1
        bsr.w     allocate_task
        movea.l   a1,a0
        bsr.w     read_actor_template
        bsr.w     set_grid_position
        clr.b     $9(a0)
        bsr.w     update_display
        rts
