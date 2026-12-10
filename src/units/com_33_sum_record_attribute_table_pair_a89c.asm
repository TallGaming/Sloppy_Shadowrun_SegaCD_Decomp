; Shadowrun Sega CD -- sum two selected-record attribute table bytes.
;
; COM_33.P [0xA89C,0xA8C4), 40 bytes; mapped direct caller(s)
; +0x4434, +0xA9C2, +0xABD8, +0xAD38, +0xAD60 belong to the matched com_33_record_pool_values_43f4 path.
; A1 points to the record. Table and record bounds remain unproven.

        org     $00ffa89c

record_attribute_table        equ     $00ffa73a

com_33_sum_record_attribute_table_pair_a89c:
        ; Add the table bytes selected by record bytes +$79 and +$78.
        movem.l d0/a2,-(a7)
        lea.l   record_attribute_table.l,a2
        clr.w   d0
        move.b  $79(a1),d0
        move.b  (a2,d0.w),d1
        clr.w   d0
        move.b  $78(a1),d0
        add.b   (a2,d0.w),d1
        andi.w  #$ff,d1
        movem.l (a7)+,d0/a2
        rts

com_33_sum_record_attribute_table_pair_a89c_end:
        ifne    com_33_sum_record_attribute_table_pair_a89c_end-$00ffa8c4
        fail    "com_33_sum_record_attribute_table_pair_a89c size changed"
        endif
