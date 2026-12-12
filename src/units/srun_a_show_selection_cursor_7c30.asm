; SRUN_A.P +$7C30 | 1 mapped copy.
; Shift the row word at +$4a by four bits.
; Combine it with the window word at +$44 before queuing the cursor command.

        org     $00ff7c30

queue_word               equ     $00ff42dc

show_selection_cursor:
        move.w  $4a(a0),d0
        lsl.w   #$4,d0
        or.w    $44(a0),d0
        ori.w   #$9100,d0
        bra.w   queue_word
