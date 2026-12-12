; SRUN_A.P +$7C42 | 1 mapped copy.
; Shift the row word at +$4a by four bits.
; Combine it with the window word at +$44 before queuing the cursor command.

        org     $00ff7c42

queue_word               equ     $00ff42dc

hide_selection_cursor:
        move.w  $4a(a0),d0
        lsl.w   #$4,d0
        or.w    $44(a0),d0
        ori.w   #$9200,d0
        bra.w   queue_word
