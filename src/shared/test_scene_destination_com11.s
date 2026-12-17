; Test the candidate cell and publish its event ID. Carry rejects movement.
; COM_11.P [$8da4,$8e80)  |  220 bytes  |  entry evidence +$84ee
; A0 points to the task record. Calls use the COM_11 RAM layout.

        org      $00ff8da4

min_column                     equ     $0021ad9e
end_column                     equ     $0021ada0
min_row                        equ     $0021ada2
end_row                        equ     $0021ada4
lookup_grid_cell               equ     $00ff4e88
lookup_slot                    equ     $00ff8e84
event_choices                  equ     $00ffbede
event_id                       equ     $00ffbfe2
event_pending                  equ     $00ffcf62

test_scene_destination_com11:
        ; D0 and D1 hold column and row. Both upper bounds are exclusive.
        movem.l  d0-d1,-(a7)
        cmpi.b   #$ff,d0
        beq.w    .blocked
        cmp.w    min_column.l,d0
        bcs.w    .blocked
        cmp.w    end_column.l,d0
        bcc.w    .blocked
        cmpi.b   #$ff,d1
        beq.w    .blocked
        cmp.w    min_row.l,d1
        bcs.w    .blocked
        cmp.w    end_row.l,d1
        bcc.w    .blocked

        ; A zero cell clears the event. Values below $20 select actor slots.
        bsr.w    lookup_grid_cell
        clr.w    d0
        move.b   (a1),d0
        beq.w    .clear_event
        cmpi.b   #$a8,d0
        bcc.b    .blocked
        cmpi.b   #$40,d0
        bcc.b    .terrain_event
        cmpi.b   #$20,d0
        bcc.b    .test_event
        movem.l  d0,-(a7)
        bsr.w    lookup_slot
        movem.l  (a7)+,d0
        cmpi.b   #$4,$47(a1)
        bcs.w    .clear_event
        bra.b    .publish_blocker

.test_event:
        cmp.w    event_id.l,d0
        beq.b    .blocked
        lea      event_choices.l,a2
        cmpi.b   #$ff,0(a2,d0.w)
        beq.b    .clear_event

.publish_blocker:
        move.w   d0,event_id.l
        move.b   #$1,event_pending.l

.blocked:
        movem.l  (a7)+,d0-d1
        ori.w    #$1,sr
        rts

        ; Terrain events can trigger a script without blocking the step.
.terrain_event:
        cmp.w    event_id.l,d0
        beq.b    .passable
        move.w   d0,event_id.l
        cmpi.w   #$80,d0
        bcc.b    .request_event
        cmpi.w   #$60,d0
        bcc.b    .passable

.request_event:
        move.b   #$1,event_pending.l
        movem.l  (a7)+,d0-d1
        andi.w   #$fffe,sr
        rts

.clear_event:
        clr.w    event_id.l

.passable:
        movem.l  (a7)+,d0-d1
        andi.w   #$fffe,sr
        rts
