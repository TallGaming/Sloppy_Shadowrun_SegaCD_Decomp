; Shadowrun Sega CD -- sum two selected-record attribute table bytes.
;
; COM_70.P [0xA826,0xA84E), 40 bytes; mapped direct caller(s)
; +0x4434, +0xA94C, +0xAB62, +0xACC2, +0xACEA belong to the matched com_70_record_pool_values_43f4 path.
; A1 points to the record. Table and record bounds remain unproven.

        org     $00ffa826

record_attribute_table        equ     $00ffa6c4

com_70_sum_record_attribute_table_pair_a826:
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

com_70_sum_record_attribute_table_pair_a826_end:
        ifne    com_70_sum_record_attribute_table_pair_a826_end-$00ffa84e
        fail    "com_70_sum_record_attribute_table_pair_a826 size changed"
        endif
