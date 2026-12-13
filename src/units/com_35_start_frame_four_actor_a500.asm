; Read the actor template, publish the grid cell and select frame four.
; COM_35.P +$A500. 1 copy.

        org     $00ffa500

task_callback              equ     $00ffa520
allocate_task              equ     $00ff3be8
read_actor_template        equ     $00ff43ac
set_grid_position          equ     $00ff4eac
publish_grid_cell          equ     $00ff4e6a

com_35_start_frame_four_actor_a500:
        lea.l     task_callback.l,a1
        bsr.w     allocate_task
        movea.l   a1,a0
        bsr.w     read_actor_template
        bsr.w     set_grid_position
        bsr.w     publish_grid_cell
        move.b    #$4,$9(a0)
        rts
