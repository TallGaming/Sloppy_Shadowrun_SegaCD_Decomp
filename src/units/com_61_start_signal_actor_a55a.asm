; Build the actor from its scene template. Clear the scene signal after grid placement.
; COM_61.P +$A55A. 1 copy.

        org     $00ffa55a

task_callback              equ     $00ffa586
allocate_task              equ     $00ff3be8
read_actor_template        equ     $00ff43ac
record_table               equ     $00ffa61e
publish_grid_cell          equ     $00ff4e6a
scene_signal               equ     $00ffceb0

com_61_start_signal_actor_a55a:
        lea.l     task_callback.l,a1
        bsr.w     allocate_task
        movea.l   a1,a0
        bsr.w     read_actor_template
        move.w    #$100,$22(a0)
        move.l    #record_table,$34(a0)
        bsr.w     publish_grid_cell
        move.b    #$0,scene_signal.l
        rts
