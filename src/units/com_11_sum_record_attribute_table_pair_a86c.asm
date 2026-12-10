; Shadowrun Sega CD -- sum two selected-record attribute table bytes.
;
; COM_11.P [0xA86C,0xA894), 40 bytes; mapped direct caller(s)
; +0x4434, +0xA992, +0xABA8, +0xAD08, +0xAD30 belong to the matched com_11_record_pool_values_43f4 path.
; A1 points to the record. Table and record bounds remain unproven.

        org     $00ffa86c

record_attribute_table        equ     $00ffa70a

com_11_sum_record_attribute_table_pair_a86c:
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

com_11_sum_record_attribute_table_pair_a86c_end:
        ifne    com_11_sum_record_attribute_table_pair_a86c_end-$00ffa894
        fail    "com_11_sum_record_attribute_table_pair_a86c size changed"
        endif
