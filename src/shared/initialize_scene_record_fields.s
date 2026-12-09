; Initialize scene-record fields from a descriptor and snapshot.
; COM_42.P [0x4DFE,0x4E5C); 94 bytes in 6 overlays.
; A0 is the scene record and A2 supplies ten descriptor bytes. The
; record type at +$08 selects a 64-byte slot at $FFB800; copy 52 bytes
; to record +$40, then call three existing record helpers. The matched
; record movement and action paths use these record coordinates.
; Descriptor, record and snapshot bounds are not established.

        org     $00ff4dfe

record_snapshot_table          equ     $00ffb800
initialize_record_helper_a     equ     $00ff639e
initialize_record_helper_b     equ     $00ff64d2
initialize_record_helper_c     equ     $00ff64f6

initialize_scene_record_fields:
        ; Copy the descriptor bytes into the scene record.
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
        ; Select the snapshot by record type and copy 52 bytes.
        clr.w     d0
        move.b    $8(a0),d0
        subq.w    #$1,d0
        mulu.w    #$40,d0
        andi.l    #$ffff,d0
        lea.l     record_snapshot_table.l,a3
        adda.l    d0,a3
        move.w    #$33,d0
        movea.l   a0,a4
        adda.l    #$40,a4
initialize_scene_record_fields_copy_snapshot_byte:
        move.b    (a3)+,(a4)+
        dbra      d0,initialize_scene_record_fields_copy_snapshot_byte
        ; Call the existing record helpers.
        bsr.w     initialize_record_helper_a
        bsr.w     initialize_record_helper_b
        bsr.w     initialize_record_helper_c
        rts

initialize_scene_record_fields_end:
        ifne    initialize_scene_record_fields_end-initialize_scene_record_fields-$5e
        fail    "initialize_scene_record_fields size changed"
        endif
