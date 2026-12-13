; Build the actor from its scene template. Scan nearby records for a target.
; COM_70.P +$A53E. 1 copy.

        org     $00ffa53e

task_callback              equ     $00ffa566
allocate_task              equ     $00ff3be8
read_actor_template        equ     $00ff43ac
record_table               equ     $00ffa576
publish_grid_cell          equ     $00ff4e6a
scan_actor_records         equ     $00ffb0c8

com_70_start_scanning_actor_a53e:
        lea.l     task_callback.l,a1
        bsr.w     allocate_task
        movea.l   a1,a0
        bsr.w     read_actor_template
        move.w    #$100,$22(a0)
        move.l    #record_table,$34(a0)
        bsr.w     publish_grid_cell
        bsr.w     scan_actor_records
        rts
