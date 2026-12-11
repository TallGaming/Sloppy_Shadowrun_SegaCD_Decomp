; Read the option-symbol byte indexed by D1 and pass it to the drawer.
; The matched option-detail renderer supplies the index.
; COM_10.P [0x7B42,0x7B4A); 8 bytes in 31 verified copies.

        org     $00ff7b42

option_symbol_table     equ     $00ff7b4a
draw_option_symbol      equ     $00ff7b5e

draw_record_option_suffix:
        move.b  option_symbol_table(pc,d1.w),d0
        bra.w   draw_option_symbol

draw_record_option_suffix_end:
        ifne    draw_record_option_suffix_end-draw_record_option_suffix-$8
        fail    "draw_record_option_suffix size changed"
        endif
