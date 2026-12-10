; Read a selected-record detail field.
; COM_23.P [0x8DAC,0x8DBA); 14 bytes in 8 game images.
; Call the existing record-detail helper and restore D0 and A2.
; Matched selected-record detail routines call this wrapper.

        org     $00ff8dac

read_record_detail_value       equ     $00ff8c34

read_record_detail_field_a:
        ; Read the record-detail field.
        movem.l   d0/a2,-(a7)
        bsr.w     read_record_detail_value
        movem.l   (a7)+,d0/a2
        rts

read_record_detail_field_a_end:
        ifne    read_record_detail_field_a_end-read_record_detail_field_a-$e
        fail    "read_record_detail_field_a size changed"
        endif
