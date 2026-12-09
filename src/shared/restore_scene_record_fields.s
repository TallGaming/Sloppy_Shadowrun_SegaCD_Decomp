; Restore scene-record fields from a descriptor and snapshot.
; COM_42.P [0x4E5C,0x4EA0); 68 bytes in 6 overlays.
; A0 is the scene record; A2 supplies ten descriptor bytes followed by
; 52 snapshot bytes. Copy those fields to the record, then call three
; existing record helpers. The related initialize routine is matched.
; Record, descriptor and snapshot bounds remain unproven.

        org     $00ff4e5c

initialize_record_helper_a     equ     $00ff639e
initialize_record_helper_b     equ     $00ff64d2
initialize_record_helper_c     equ     $00ff64f6

restore_scene_record_fields:
        ; Copy descriptor bytes into their scene-record fields.
        move.b    (a2)+,$7a(a0)
        move.b    (a2)+,$75(a0)
        move.b    (a2)+,$76(a0)
        move.b    (a2)+,$8(a0)
        move.b    (a2)+,$30(a0)
        move.b    (a2)+,$3d(a0)
        move.b    (a2)+,$7b(a0)
        move.b    (a2)+,d0
        move.b    (a2)+,d0
        move.b    (a2)+,$79(a0)
        ; Copy the snapshot to record +$40.
        movea.l   a0,a3
        adda.l    #$40,a3
        move.w    #$19,d0
restore_scene_record_fields_copy_snapshot_word:
        move.w    (a2)+,(a3)+
        dbra      d0,restore_scene_record_fields_copy_snapshot_word
        ; Call the existing record initialization helpers.
        bsr.w     initialize_record_helper_a
        bsr.w     initialize_record_helper_b
        bsr.w     initialize_record_helper_c
        rts

restore_scene_record_fields_end:
        ifne    restore_scene_record_fields_end-restore_scene_record_fields-$44
        fail    "restore_scene_record_fields size changed"
        endif
