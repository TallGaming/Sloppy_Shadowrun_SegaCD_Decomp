; Update a linked record's direction when its position differs from A0.
; COM_10.P [0x4F2E,0x4F6E), 64 bytes in 25 selected overlays.
; The matched grid-input tasks call this routine. A0+$30 points to the
; linked record. The helper at entry-$FDC receives the two coordinate
; pairs in D0-D3 and returns a value in D0; its word is shifted right and
; its low byte is compared with linked record byte +$41. If it changes, store it and
; call the helpers at entry+$C6 and entry-$1034 with A0 set to the linked
; record. Restore the original A0 before return. Helper effects and
; record bounds are not established here.

        org     $00ff4f2e

update_linked_record_direction:
        movea.l $30(a0),a1
        move.w  $0a(a1),d1
        move.w  $0e(a1),d0
        move.w  $0a(a0),d3
        move.w  $0e(a0),d2
        cmp.w   d1,d3
        bne.b   .calculate_direction
        cmp.w   d0,d2
        beq.b   .done

.calculate_direction:
        bsr.w   update_linked_record_direction-$fdc
        lsr.w   #1,d0
        cmp.b   $41(a1),d0
        beq.b   .done
        movem.l a0,-(a7)
        movea.l a1,a0
        move.b  d0,$41(a0)
        bsr.w   update_linked_record_direction+$c6
        bsr.w   update_linked_record_direction-$1034
        movem.l (a7)+,a0

.done:
        rts

update_linked_record_direction_end:
        ifne    update_linked_record_direction_end-update_linked_record_direction-$40
        fail    "linked record direction size changed"
        endif
