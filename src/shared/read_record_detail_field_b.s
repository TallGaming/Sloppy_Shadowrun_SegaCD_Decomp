; Read another selected-record detail field.
; COM_23.P [0x8DCE,0x8DDC); 14 bytes in 8 game images.
; Call the existing record-detail helper and restore D0 and A2.
; Matched selected-record detail and scene-record routines call this
; wrapper.

        org     $00ff8dce

read_record_detail_value       equ     $00ff8c1a

read_record_detail_field_b:
        ; Read the record-detail field.
        movem.l   d0/a2,-(a7)
        bsr.w     read_record_detail_value
        movem.l   (a7)+,d0/a2
        rts

read_record_detail_field_b_end:
        ifne    read_record_detail_field_b_end-read_record_detail_field_b-$e
        fail    "read_record_detail_field_b size changed"
        endif
