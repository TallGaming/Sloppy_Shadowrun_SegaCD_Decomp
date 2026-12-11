; Prepare the record-option detail table arguments.
; The matched option-detail renderer calls this entry.
; COM_10.P [0xAF54,0xAF66); 18 bytes in 30 verified copies.

        org     $00ffaf54

option_source_pointer   equ     $0021ab96
option_destination      equ     $0021ab50
prepare_choice_slots    equ     $00ffaf88

prepare_record_option_detail_table:
        move.w  #$1c,d1
        movea.l option_source_pointer.l,a3
        lea     option_destination.l,a4
        bra.b   prepare_choice_slots

prepare_record_option_detail_table_end:
        ifne    prepare_record_option_detail_table_end-prepare_record_option_detail_table-$12
        fail    "prepare_record_option_detail_table size changed"
        endif
