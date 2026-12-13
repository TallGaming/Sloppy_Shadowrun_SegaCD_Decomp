; Build a grid actor from a 57-byte template. Use field $4E to select linked data.
; COM_30.P +$B386. 1 copies.

        org     $00ffb386

task_callback              equ     $00ffb910
allocate_task              equ     $00ff3be8
read_actor_template        equ     $00ff43ac
record_table               equ     $00ffb37c
publish_grid_cell          equ     $00ff4e6a
update_actor_flags         equ     $00ffb11c
next_callback              equ     $00ffb27a
select_linked_data         equ     $00ffbb74
linked_count               equ     $00ffceb1

com_30_start_linked_actor_b386:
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
