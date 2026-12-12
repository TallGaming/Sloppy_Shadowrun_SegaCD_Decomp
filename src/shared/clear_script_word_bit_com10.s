; COM_10.P +$1E52 | 34 mapped copies.
; The script table entry selects the shared flag word. The branch entry
; uses the word supplied in A2. Write the modified low word back.

        org     $00ff1e52

script_flags             equ     $00ffbd9a

clear_script_word_bit:
        lea.l   script_flags.l,a2

clear_selected_bit:
        move.w  (a2),d1
        bclr.l  d0,d1
        move.w  d1,(a2)
        rts
