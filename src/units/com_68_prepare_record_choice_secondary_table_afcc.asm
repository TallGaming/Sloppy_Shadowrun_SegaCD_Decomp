; COM_68.P +$AFCC | 1 mapped copy.
; Select the record source pointer and the corresponding Word RAM table.
; Pass the field selector in D1 to the record table copy helper.

        org     $00ffafcc

result_table             equ     $0021ab64
record_source            equ     $0021ab8a
copy_record_data         equ     $00ffb010

prepare_record_choice_secondary_table:
        move.w  #$18,d1
        movea.l record_source.l,a3
        lea.l   result_table.l,a4
        bra.b   copy_record_data
