; SRUN_M.PRG +$304E | 1 mapped copy.
; Shift the row word at +$40 by four bits.
; Combine it with the window word at +$44 before queuing the cursor command.

        org     $00ff304e

queue_word               equ     $00ff58ea

show_selection_cursor:
        move.w  $40(a0),d0
        lsl.w   #$4,d0
        or.w    $44(a0),d0
        ori.w   #$9100,d0
        bra.w   queue_word
