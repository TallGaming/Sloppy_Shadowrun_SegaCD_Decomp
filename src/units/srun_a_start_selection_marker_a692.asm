; Start and publish the selected-record marker.
; SRUN_A.P [0xA692,0xA69E); 12 bytes. A matched script-record
; state task calls this helper. The event service remains separate.

        org     $00ffa692

send_selection_event    equ $00ff42dc
update_selection_marker equ $00ffa7f2

srun_a_start_selection_marker_a692:
        move.w  #$8001,d0
        bsr.w   send_selection_event
        bra.w   update_selection_marker
