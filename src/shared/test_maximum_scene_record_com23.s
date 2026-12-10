; Test for a scene record at the maximum value.
; COM_23.P [0x4A72,0x4AAE); 60 bytes in 2 game images.
; Scan the scene-record pool for an eligible record whose +$78 byte
; matches the shared maximum. Clear carry on a match; otherwise set it.
; The matched scene-record rank routine publishes the maximum.

        org     $00ff4a72

scene_record_pool              equ     $00ffc800
maximum_record_value           equ     $00ffc3b2

test_maximum_scene_record_com23:
        ; Prepare the scene-record scan.
        lea.l     scene_record_pool.l,a1
        move.w    #$2f,d7
test_maximum_scene_record_com23_next_record:
        ; Test the next eligible record.
        btst.b    #$6,$7(a1)
        beq.b     test_maximum_scene_record_com23_advance_record
        btst.b    #$5,$7(a1)
        bne.b     test_maximum_scene_record_com23_advance_record
        move.b    $78(a1),d0
        cmp.b     maximum_record_value.l,d0
        beq.b     test_maximum_scene_record_com23_found_record
test_maximum_scene_record_com23_advance_record:
        adda.l    #$80,a1
        dbra      d7,test_maximum_scene_record_com23_next_record
        ori.w     #$1,sr
        rts
test_maximum_scene_record_com23_found_record:
        ; Report a matching record.
        andi.w    #$fffe,sr
        rts

test_maximum_scene_record_com23_end:
        ifne    test_maximum_scene_record_com23_end-test_maximum_scene_record_com23-$3c
        fail    "test_maximum_scene_record_com23 size changed"
        endif
