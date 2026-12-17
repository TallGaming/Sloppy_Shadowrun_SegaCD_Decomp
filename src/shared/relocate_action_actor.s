; Move the active actor to the selected grid coordinates.
; COM_11 only. The action selector reached this entry in the victory replay.

        org     $00ff430a

active_actor               equ     $0021abd4
release_grid_cell          equ     $00ff4e54
target_coordinates         equ     $0021abee
set_actor_position         equ     $00ff4eac
occupy_grid_cell           equ     $00ff4e6a
continue_action            equ     $00ff405c

relocate_action_actor:
        ; Keep the scheduler record while the grid helpers use the actor in A0.
        movem.l  a0,-(a7)
        movea.l  active_actor.l,a0
        bsr.w    release_grid_cell
        move.w   target_coordinates.l,$42(a0)
        bsr.w    set_actor_position
        bsr.w    occupy_grid_cell
        movem.l  (a7)+,a0
        ; Restore the actor argument for the common action path.
        movea.l  active_actor.l,a1
        bra.w    continue_action
