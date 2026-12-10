; Double a record-detail value.
; COM_23.P [0x8DBE,0x8DCE); 16 bytes in 8 game images.
; Call the existing record-detail helper and double D1. Restore D0 and
; A2 before returning. Matched selected-record detail routines call this
; wrapper.

        org     $00ff8dbe

read_record_detail_value       equ     $00ff8c1a

double_record_detail_value:
        ; Read and double the record-detail value.
        movem.l   d0/a2,-(a7)
        bsr.w     read_record_detail_value
        lsl.w     #$1,d1
        movem.l   (a7)+,d0/a2
        rts

double_record_detail_value_end:
        ifne    double_record_detail_value_end-double_record_detail_value-$10
        fail    "double_record_detail_value size changed"
        endif
