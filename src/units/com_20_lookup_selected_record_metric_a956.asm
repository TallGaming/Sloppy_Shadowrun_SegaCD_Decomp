; COM_20.P +$A956 | 1 mapped copy.
; The selected record calculation adds this byte to its running value.
; Use the word index in Word RAM and clear the high byte of D1.

        org     $00ffa956

metric_index             equ     $0021ac1a
metric_table             equ     $00ffa85a

lookup_selected_record_metric:
        move.w  metric_index.l,d0
        lea.l   metric_table.l,a2
        clr.w   d1
        move.b  0(a2,d0.w),d1
        rts
