; COM_42.P +$2E0E | 6 mapped copies.
; The selection task supplies the window bits at +8.
; Shift the selected row by four and combine it with command $9100.

        org     $00ff2e0e

queue_word               equ     $00ff3c7c
selected_row             equ     $00ffc71c

show_script_selection_cursor:
        move.w  selected_row.l,d0
        lsl.w   #$4,d0
        or.w    $8(a0),d0
        ori.w   #$9100,d0
        bra.w   queue_word
