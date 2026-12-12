; COM_23.P +$8684 | 2 mapped copies.
; The input task supplies the row at +$40 and the window word at +$44.
; Shift the row by four bits and submit the marker command.

        org     $00ff8684

queue_word               equ     $00ff36da

show_selection_marker:
        move.w  $40(a0),d0
        lsl.w   #$4,d0
        or.w    $44(a0),d0
        ori.w   #$9100,d0
        bra.w   queue_word
