; Shadowrun Sega CD -- sum two selected-record attribute table bytes.
;
; COM_73.P [0xA946,0xA96E), 40 bytes; mapped direct caller(s)
; +0x4434, +0xAA6C, +0xAC82, +0xADE2, +0xAE0A belong to the matched com_73_record_pool_values_43f4 path.
; A1 points to the record. Table and record bounds remain unproven.

        org     $00ffa946

record_attribute_table        equ     $00ffa7e4

com_73_sum_record_attribute_table_pair_a946:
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

com_73_sum_record_attribute_table_pair_a946_end:
        ifne    com_73_sum_record_attribute_table_pair_a946_end-$00ffa96e
        fail    "com_73_sum_record_attribute_table_pair_a946 size changed"
        endif
