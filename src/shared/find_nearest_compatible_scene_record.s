; Find the nearest compatible record in the scene pool.
; COM_42.P [0x9228,0x92BA); 146 bytes in 3 overlays.
; Use A0+$75/+$76 as coordinates. Scan four records at $FFC880,
; stride $80. Require bit 6 set, bit 5 clear and compatible +$7A values.
; Select the smallest sum of absolute coordinate differences. A1 receives
; the record and carry clears; carry sets if none qualifies. The COM_23
; nearest-record routine is matched. Record and pool bounds are unproven.

        org     $00ff9228

record_pool                    equ     $00ffc880

find_nearest_compatible_scene_record:
        ; Read the origin and start the four-record scan.
        clr.w     d0
        clr.w     d1
        move.b    $75(a0),d0
        move.b    $76(a0),d1
        lea.l     record_pool.l,a2
        move.w    #$3,d4
        move.w    #$ffff,d5
find_nearest_compatible_scene_record_next_record:
        ; Skip inactive or incompatible records.
        btst.b    #$6,$7(a2)
        beq.b     find_nearest_compatible_scene_record_advance_record
        btst.b    #$5,$7(a2)
        bne.b     find_nearest_compatible_scene_record_advance_record
        cmpi.b    #$4,$7a(a0)
        beq.b     find_nearest_compatible_scene_record_test_candidate_type
        cmpi.b    #$5,$7a(a0)
        beq.b     find_nearest_compatible_scene_record_require_type_four
find_nearest_compatible_scene_record_test_candidate_type:
        cmpi.b    #$4,$7a(a2)
        bcs.b     find_nearest_compatible_scene_record_measure_distance
        cmpi.b    #$5,$7a(a2)
        bcs.b     find_nearest_compatible_scene_record_advance_record
        bcc.b     find_nearest_compatible_scene_record_measure_distance
find_nearest_compatible_scene_record_require_type_four:
        cmpi.b    #$4,$7a(a2)
        bne.b     find_nearest_compatible_scene_record_advance_record
find_nearest_compatible_scene_record_measure_distance:
        ; Calculate and compare the coordinate distance.
        clr.w     d2
        clr.w     d3
        move.b    $75(a2),d2
        move.b    $76(a2),d3
        sub.w     d0,d2
        bpl.b     find_nearest_compatible_scene_record_absolute_y_difference
        neg.w     d2
find_nearest_compatible_scene_record_absolute_y_difference:
        sub.w     d1,d3
        bpl.b     find_nearest_compatible_scene_record_compare_distance
        neg.w     d3
find_nearest_compatible_scene_record_compare_distance:
        add.w     d3,d2
        cmp.w     d5,d2
        bcc.b     find_nearest_compatible_scene_record_advance_record
        move.w    d2,d5
        movea.l   a2,a1
find_nearest_compatible_scene_record_advance_record:
        ; Advance through the pool and return the result.
        adda.l    #$80,a2
        dbra      d4,find_nearest_compatible_scene_record_next_record
        cmpi.w    #$ffff,d5
        beq.b     find_nearest_compatible_scene_record_no_record
        andi.w    #$fffe,sr
        rts
find_nearest_compatible_scene_record_no_record:
        ori.w     #$1,sr
        rts

find_nearest_compatible_scene_record_end:
        ifne    find_nearest_compatible_scene_record_end-find_nearest_compatible_scene_record-$92
        fail    "find_nearest_compatible_scene_record size changed"
        endif
