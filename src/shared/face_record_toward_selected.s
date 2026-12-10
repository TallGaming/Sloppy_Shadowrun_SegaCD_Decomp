; Update A1's facing when A0 and A1 have different scene positions.
; Existing helpers calculate the direction and refresh the changed record.

        org     $00ff4f32

existing_direction_helper equ $00ff3f52
existing_frame_helper     equ $00ff4ff4
existing_record_helper    equ $00ff3efa

face_record_toward_selected:
        move.w  $a(a1),d1
        move.w  $e(a1),d0
        move.w  $a(a0),d3
        move.w  $e(a0),d2
        cmp.w   d1,d3
        bne.b   face_record_toward_selected_update
        cmp.w   d0,d2
        beq.b   face_record_toward_selected_done

face_record_toward_selected_update:
        bsr.w   existing_direction_helper
        lsr.w   #1,d0
        cmp.b   $41(a1),d0
        beq.b   face_record_toward_selected_done
        movem.l a0,-(a7)
        movea.l a1,a0
        move.b  d0,$41(a0)
        bsr.w   existing_frame_helper
        bsr.w   existing_record_helper
        movem.l (a7)+,a0

face_record_toward_selected_done:
        rts
