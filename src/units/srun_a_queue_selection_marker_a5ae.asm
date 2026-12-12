; Issue the selection command before entering the matched marker update.
; SRUN_A.P +$A5AE

        org     $00ffa5ae

queue_command           equ     $00ff42dc
update_marker           equ     $00ffa7f2

srun_a_queue_selection_marker_a5ae:
        move.w  #$8000,d0
        bsr.w   queue_command
        bra.w   update_marker
