; Convert facing and scene speed into signed horizontal and vertical deltas.
; COM_11.P [$86e8,$8726)  |  62 bytes  |  entry evidence +$84ea
; A0 points to the task record. Calls use the COM_11 RAM layout.

        org      $00ff86e8

step_speed                     equ     $00ffcff6

set_scene_step_velocity_com11:
        ; Preserve the candidate cell in D0 and D1 across the velocity change.
        movem.l  d0-d1,-(a7)
        move.l   step_speed.l,d0
        clr.l    d1
        cmpi.b   #$0,$41(a0)
        beq.b    .store_velocity
        neg.l    d0
        cmpi.b   #$4,$41(a0)
        beq.b    .store_velocity
        clr.l    d0
        move.l   step_speed.l,d1
        cmpi.b   #$2,$41(a0)
        beq.b    .store_velocity
        neg.l    d1

        ; A0+$12 and A0+$16 are the two longword velocity components.
.store_velocity:
        move.l   d0,$12(a0)
        move.l   d1,$16(a0)
        movem.l  (a7)+,d0-d1
        rts
