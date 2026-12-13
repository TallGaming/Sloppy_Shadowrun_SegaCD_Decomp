; Build a grid actor from a 57-byte template. Test flag six before setting the callback.
; COM_66.P +$B226. 1 copies.

        org     $00ffb226

task_callback              equ     $00ffb25e
allocate_task              equ     $00ff3be8
read_actor_template        equ     $00ff43ac
record_table               equ     $00ffb360
publish_grid_cell          equ     $00ff4e6a
update_actor_flags         equ     $00ffb100

com_66_start_template_actor_b226:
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
