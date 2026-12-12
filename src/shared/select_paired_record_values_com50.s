; COM_50.P +$60A0 | 2 mapped copies.
; Select pointer table offset $180 for the paired record panel.
; Both overlay continuations branch to the matched preparation routine.

        org     $00ff60a0

prepare_paired_values    equ     $00ff6020

select_paired_record_values:
        move.w  #$180,d0
        bra.w   prepare_paired_values
