; Read the actor template, publish the grid cell and start the display at frame zero.
; COM_30.P +$A53E. 1 copy.

        org     $00ffa53e

task_callback              equ     $00ffa560
allocate_task              equ     $00ff3be8
read_actor_template        equ     $00ff43ac
set_grid_position          equ     $00ff4eac
publish_grid_cell          equ     $00ff4e6a
update_display             equ     $00ff3e10

com_30_start_frame_zero_actor_a53e:
        lea.l     task_callback.l,a1
        bsr.w     allocate_task
        movea.l   a1,a0
        bsr.w     read_actor_template
        bsr.w     set_grid_position
        bsr.w     publish_grid_cell
        clr.b     $9(a0)
        bsr.w     update_display
        rts
