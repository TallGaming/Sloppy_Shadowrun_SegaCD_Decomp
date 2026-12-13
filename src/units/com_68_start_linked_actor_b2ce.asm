; Build a grid actor from a 57-byte template. Use field $4E to select linked data.
; COM_68.P +$B2CE. 1 copies.

        org     $00ffb2ce

task_callback              equ     $00ffb8e2
allocate_task              equ     $00ff3e1c
read_actor_template        equ     $00ff4702
record_table               equ     $00ffb316
publish_grid_cell          equ     $00ff517c
update_actor_flags         equ     $00ffb068
next_callback              equ     $00ffb1c6
select_linked_data         equ     $00ffbb66
linked_count               equ     $00ffceb1

com_68_start_linked_actor_b2ce:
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

record_ready:
        move.l    #next_callback,$1a(a0)
        clr.w     d0
        move.b    $4e(a0),d0
        bsr.w     select_linked_data
        addq.b    #$1,linked_count.l
        rts
