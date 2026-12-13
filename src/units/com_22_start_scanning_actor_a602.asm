; Build the actor from its scene template. Scan nearby records for a target.
; COM_22.P +$A602. 1 copy.

        org     $00ffa602

task_callback              equ     $00ffa62a
allocate_task              equ     $00ff3be8
read_actor_template        equ     $00ff43ac
record_table               equ     $00ffa6e0
publish_grid_cell          equ     $00ff4e6a
scan_actor_records         equ     $00ffb218

com_22_start_scanning_actor_a602:
        lea.l     task_callback.l,a1
        bsr.w     allocate_task
        movea.l   a1,a0
        bsr.w     read_actor_template
        move.w    #$100,$22(a0)
        move.l    #record_table,$34(a0)
        bsr.w     publish_grid_cell
        bsr.w     scan_actor_records
        rts
