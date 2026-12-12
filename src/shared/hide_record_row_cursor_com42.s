; COM_42.P +$2B78 | 6 mapped copies.
; The three-row selection task stores its current row at $FFC71C.
; Combine the row and window bits with command $9200.

        org     $00ff2b78

queue_word               equ     $00ff3c7c
window_bits              equ     $00ffc388
selected_row             equ     $00ffc71c

hide_record_row_cursor:
        move.w  selected_row.l,d0
        lsl.w   #$4,d0
        or.w    window_bits.l,d0
        ori.w   #$9200,d0
        bra.w   queue_word
