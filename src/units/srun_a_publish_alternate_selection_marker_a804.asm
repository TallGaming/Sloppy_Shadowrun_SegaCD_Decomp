; Publish the alternate selected cursor marker.
; SRUN_A.P [0xA804,0xA816); 18 bytes. The mapped selection-input path
; passes the record cursor and marker fields to this helper.
; The event service remains outside this unit.

        org     $00ffa804

send_selection_event    equ $00ff42dc

srun_a_publish_alternate_selection_marker_a804:
        move.w  $40(a0),d0
        lsl.w   #4,d0
        or.w    $44(a0),d0
        ori.w   #$9200,d0
        bra.w   send_selection_event
