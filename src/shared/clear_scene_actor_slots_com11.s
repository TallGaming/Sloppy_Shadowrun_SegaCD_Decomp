; Scan 32 slots and clear active actors with class four or higher.
; COM_11.P [$8138,$816c)  |  52 bytes  |  entry evidence +$866e
; A0 is preserved. D6 counts down from 31 through zero.

        org      $00ff8138

clear_record                   equ     $00ff3ca8
release_actor_cell             equ     $00ff4e54
actor_slots                    equ     $00ffd000

clear_scene_actor_slots_com11:
        movem.l  a0,-(a7)
        lea      actor_slots.l,a0
        move.w   #$1f,d6

        ; Release the occupied cell before clearing its owning slot.
.scan_slot:
        tst.w    $0(a0)
        beq.b    .next_slot
        cmpi.b   #$4,$47(a0)
        bcs.b    .next_slot
        bsr.w    release_actor_cell
        bsr.w    clear_record

.next_slot:
        adda.l   #$80,a0
        dbra     d6,.scan_slot
        movem.l  (a7)+,a0
        rts
