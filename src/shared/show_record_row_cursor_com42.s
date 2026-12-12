; COM_42.P +$2B62 | 6 mapped copies.
; The three-row selection task stores its current row at $FFC71C.
; Combine the row and window bits with command $9100.

        org     $00ff2b62

queue_word               equ     $00ff3c7c
window_bits              equ     $00ffc388
selected_row             equ     $00ffc71c

show_record_row_cursor:
        move.w  selected_row.l,d0
        lsl.w   #$4,d0
        or.w    window_bits.l,d0
        ori.w   #$9100,d0
        bra.w   queue_word
