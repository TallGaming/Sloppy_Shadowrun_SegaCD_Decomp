; COM_23.P +$8696 | 2 mapped copies.
; The input task supplies the row at +$40 and the window word at +$44.
; Shift the row by four bits and submit the marker command.

        org     $00ff8696

queue_word               equ     $00ff36da

hide_selection_marker:
        move.w  $40(a0),d0
        lsl.w   #$4,d0
        or.w    $44(a0),d0
        ori.w   #$9200,d0
        bra.w   queue_word
