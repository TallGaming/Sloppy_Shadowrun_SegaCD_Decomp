; Prepare the primary record-choice table arguments.
; The matched choice-summary renderer calls this entry.
; COM_10.P [0xAF1E,0xAF30); 18 bytes in 30 verified copies.

        org     $00ffaf1e

choice_source_pointer   equ     $0021ab86
choice_destination      equ     $0021ab14
prepare_choice_slots    equ     $00ffaf88

prepare_record_choice_primary_table:
        move.w  #$18,d1
        movea.l choice_source_pointer.l,a3
        lea     choice_destination.l,a4
        bra.b   prepare_choice_slots

prepare_record_choice_primary_table_end:
        ifne    prepare_record_choice_primary_table_end-prepare_record_choice_primary_table-$12
        fail    "prepare_record_choice_primary_table size changed"
        endif
