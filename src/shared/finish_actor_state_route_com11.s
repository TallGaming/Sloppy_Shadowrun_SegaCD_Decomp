; Finish the selected route and resume the saved record task.
; COM_11.P [$670c,$674a)  |  62 bytes  |  entry evidence +$6524

        org      $00ff670c

yield_record                   equ     $00ff3cea
refresh_record                 equ     $00ff3efa
occupy_grid_cell               equ     $00ff4e6a
position_actor                 equ     $00ff4eac
update_facing                  equ     $00ff4ff4
moving_slots                   equ     $00ffceb0
route_busy                     equ     $00ffcfbe
final_facing                   equ     $00ffcfcc

finish_actor_state_route_com11:
        ; Rebuild the actor display before reclaiming its grid cell.
        move.w   final_facing.l,d0
        move.b   d0,$41(a0)
        bsr.w    update_facing
        bsr.w    refresh_record
        bsr.w    yield_record
        bsr.w    occupy_grid_cell
        bsr.w    position_actor
        clr.b    route_busy.l

        ; Only the four party slots have bits in the movement mask.
        move.w   $1e(a0),d0
        cmpi.w   #$4,d0
        bcc.b    .resume_task
        bclr.b   d0,moving_slots.l

.resume_task:
        movea.l  $38(a0),a2
        move.l   a2,$2(a0)
        jmp      (a2)
