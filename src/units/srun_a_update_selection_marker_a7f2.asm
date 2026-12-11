; Publish the selected cursor and marker style.
; SRUN_A.P [0xA7F2,0xA804); 18 bytes. Matched selection tasks and
; the matched marker setup pass the record fields to this helper.
; The event service remains outside this unit.

        org     $00ffa7f2

send_selection_event    equ $00ff42dc

srun_a_update_selection_marker_a7f2:
        move.w  $40(a0),d0
        lsl.w   #4,d0
        or.w    $44(a0),d0
        ori.w   #$9100,d0
        bra.w   send_selection_event
