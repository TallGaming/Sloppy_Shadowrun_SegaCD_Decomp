; Build a grid actor from a 57-byte template. Test flag six before setting the callback.
; COM_68.P +$B18E. 1 copies.

        org     $00ffb18e

task_callback              equ     $00ffb1c6
allocate_task              equ     $00ff3e1c
read_actor_template        equ     $00ff4702
record_table               equ     $00ffb2c4
publish_grid_cell          equ     $00ff517c
update_actor_flags         equ     $00ffb068

com_68_start_template_actor_b18e:
        lea.l     task_callback.l,a1
        bsr.w     allocate_task
        movea.l   a1,a0
        bsr.w     read_actor_template
        move.w    #$100,$22(a0)
        move.l    #record_table,$34(a0)
        bsr.w     publish_grid_cell
        ; Only records with bit six set take the extra setup path.
        btst.b    #$6,$7(a0)
        beq.b     record_ready
        bsr.w     update_actor_flags
        move.l    #task_callback,$2(a0)

record_ready:
        rts
