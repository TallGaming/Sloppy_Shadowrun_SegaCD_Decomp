; Read a selected-record detail group.
; COM_23.P [0x8C34,0x8C4E); 26 bytes in 8 game images.
; Pass selectors 3, 4 and 5 to the existing record-detail helper.
; Restore D2-D5 and A2 before return. Matched selected-record detail
; wrappers call this routine.

        org     $00ff8c34

read_record_detail_group       equ     $00ff8ca6

read_record_detail_group_a:
        ; Read the selected record-detail group.
        movem.l   d2-d5/a2,-(a7)
        move.b    #$3,d1
        move.b    #$4,d2
        move.b    #$5,d3
        bsr.w     read_record_detail_group
        movem.l   (a7)+,d2-d5/a2
        rts

read_record_detail_group_a_end:
        ifne    read_record_detail_group_a_end-read_record_detail_group_a-$1a
        fail    "read_record_detail_group_a size changed"
        endif
