; Compare a scene record position with its linked target. When the positions
; and direction differ, compute the direction, update the linked record, and
; invoke the existing animation helpers. The matched scene-target task calls
; this routine.
;
; COM_42.P file+$6402; 64 code bytes.
; Mapped callers, canonical copies and all control-flow targets were checked.
; External helper bodies and data are outside this source.

        org     $00ff6402

existing_helper_38fc           equ     $00ff38fc
existing_helper_3970           equ     $00ff3970
existing_helper_64f6           equ     $00ff64f6


; Entry.
face_scene_record_toward_target_com42:
        movea.l   $30(a0),a1
        move.w    $a(a1),d1
        move.w    $e(a1),d0
        move.w    $a(a0),d3
        move.w    $e(a0),d2
        cmp.w     d1,d3
        bne.b     face_scene_record_toward_target_com42_calculate_direction
        cmp.w     d0,d2
        beq.b     face_scene_record_toward_target_com42_return

; Calculate direction.
face_scene_record_toward_target_com42_calculate_direction:
        bsr.w     existing_helper_3970
        lsr.w     #$1,d0
        cmp.b     $30(a1),d0
        beq.b     face_scene_record_toward_target_com42_return
        movem.l   a0,-(a7)
        movea.l   a1,a0
        move.b    d0,$30(a0)
        bsr.w     existing_helper_64f6
        bsr.w     existing_helper_38fc
        movem.l   (a7)+,a0

; Return.
face_scene_record_toward_target_com42_return:
        rts
