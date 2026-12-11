; Scale the record index by $16 and select the $10 display row.
; The matched action-record field renderer supplies D0.
; COM_24.P [0x7A78,0x7A82); 10 bytes in 7 verified copies.

        org     $00ff7a78

continue_attribute_row  equ     $00ff7a8a

prepare_action_record_attribute_row:
        mulu.w  #$16,d0
        move.w  #$10,d1
        bra.b   continue_attribute_row

prepare_action_record_attribute_row_end:
        ifne    prepare_action_record_attribute_row_end-prepare_action_record_attribute_row-$a
        fail    "prepare_action_record_attribute_row size changed"
        endif
