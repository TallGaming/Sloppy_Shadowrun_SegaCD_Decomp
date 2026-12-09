; Find the nearest eligible record in a four-record pool.
; COM_23.P [0xA41E,0xA48E); 112 bytes in 5 overlays.
; Use A0+$75/+$76 as coordinates. Scan four records at $FFC880,
; stride $80; require record flag bit 6 set, bit 5 clear and +$7A below 4.
; Choose the minimum sum of absolute coordinate differences. A1 receives
; the record and carry clears, or carry sets if none qualifies.
; Coordinate, pointer and pool bounds are not established.

        org     $00ffa41e

record_pool                    equ     $00ffc880

find_nearest_active_scene_record:
        ; Read the origin and start the four-record scan.
        clr.w     d0
        clr.w     d1
        move.b    $75(a0),d0
        move.b    $76(a0),d1
        lea.l     record_pool.l,a2
        move.w    #$3,d4
        move.w    #$ffff,d5
find_nearest_active_scene_record_next_record:
        ; Skip ineligible records and calculate the two coordinate differences.
        btst.b    #$6,$7(a2)
        beq.b     find_nearest_active_scene_record_advance_record
        btst.b    #$5,$7(a2)
        bne.b     find_nearest_active_scene_record_advance_record
        cmpi.b    #$4,$7a(a2)
        bcc.b     find_nearest_active_scene_record_advance_record
        clr.w     d2
        clr.w     d3
        move.b    $75(a2),d2
        move.b    $76(a2),d3
        sub.w     d0,d2
        bpl.b     find_nearest_active_scene_record_absolute_y_difference
        neg.w     d2
find_nearest_active_scene_record_absolute_y_difference:
        sub.w     d1,d3
        bpl.b     find_nearest_active_scene_record_compare_distance
        neg.w     d3
find_nearest_active_scene_record_compare_distance:
        ; Keep the first record with a smaller distance.
        add.w     d3,d2
        cmp.w     d5,d2
        bcc.b     find_nearest_active_scene_record_advance_record
        move.w    d2,d5
        movea.l   a2,a1
find_nearest_active_scene_record_advance_record:
        ; Advance to the next record and report the search result.
        adda.l    #$80,a2
        dbra      d4,find_nearest_active_scene_record_next_record
        cmpi.w    #$ffff,d5
        beq.b     find_nearest_active_scene_record_no_record
        andi.w    #$fffe,sr
        rts
find_nearest_active_scene_record_no_record:
        ori.w     #$1,sr
        rts

find_nearest_active_scene_record_end:
        ifne    find_nearest_active_scene_record_end-find_nearest_active_scene_record-$70
        fail    "find_nearest_active_scene_record size changed"
        endif
