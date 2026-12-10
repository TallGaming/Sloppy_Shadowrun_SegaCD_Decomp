; Test whether a record category ID occurs in the seven-entry list.
; COM_10.P [0xA63C,0xA65A), 30 bytes in the selected overlays. The
; maintained record-choice paths use the list at $21AD8E. Search for
; D1.B in order. Return carry clear on a match and carry set otherwise.
; A2 and D6 advance during the scan; list bounds are fixed by the code.

        org     $00ffa63c

record_category_list    equ     $0021ad8e

test_record_category_id:
        lea.l   record_category_list.l,a2
        move.w  #6,d6

.next_id:
        cmp.b   (a2)+,d1
        beq.b   .found
        dbra    d6,.next_id
        ori.w   #1,sr
        rts

.found:
        andi.w  #$fffe,sr
        rts

test_record_category_id_end:
        ifne    test_record_category_id_end-test_record_category_id-$1e
        fail    "record category test size changed"
        endif
