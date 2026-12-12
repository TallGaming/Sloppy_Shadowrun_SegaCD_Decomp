; COM_68.P +$AFA8 | 1 mapped copy.
; Select the record source pointer and the corresponding Word RAM table.
; Pass the field selector in D1 to the record table copy helper.

        org     $00ffafa8

result_table             equ     $0021ab14
record_source            equ     $0021ab86
copy_record_data         equ     $00ffb010

prepare_record_choice_primary_table:
        move.w  #$18,d1
        movea.l record_source.l,a3
        lea.l   result_table.l,a4
        bra.b   copy_record_data
