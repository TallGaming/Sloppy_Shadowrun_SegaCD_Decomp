; Find an active scene record with a selected key.
; COM_42.P [0x4F0E,0x4F4A); 60 bytes in 6 overlays.
; Scan 48 records at $FFC800 with an $80-byte stride. Require record
; flag bit 6 set and bit 5 clear, and compare record byte +$78 with
; the byte at $FFC4B2. Return A1 and clear carry for a match; otherwise
; set carry. The caller is in the scene-record path. Bounds are unproven.

        org     $00ff4f0e

scene_record_pool              equ     $00ffc800
selected_record_key            equ     $00ffc4b2

find_active_scene_record_by_key:
        ; Start the 48-record scene pool scan.
        lea.l     scene_record_pool.l,a1
        move.w    #$2f,d7
find_active_scene_record_by_key_next_record:
        ; Skip inactive records and compare the selected key.
        btst.b    #$6,$7(a1)
        beq.b     find_active_scene_record_by_key_advance_record
        btst.b    #$5,$7(a1)
        bne.b     find_active_scene_record_by_key_advance_record
        move.b    $78(a1),d0
        cmp.b     selected_record_key.l,d0
        beq.b     find_active_scene_record_by_key_record_found
find_active_scene_record_by_key_advance_record:
        ; Advance through the pool and report failure if exhausted.
        adda.l    #$80,a1
        dbra      d7,find_active_scene_record_by_key_next_record
        ori.w     #$1,sr
        rts
find_active_scene_record_by_key_record_found:
        ; Return the matching record with carry clear.
        andi.w    #$fffe,sr
        rts

find_active_scene_record_by_key_end:
        ifne    find_active_scene_record_by_key_end-find_active_scene_record_by_key-$3c
        fail    "find_active_scene_record_by_key size changed"
        endif
