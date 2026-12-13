; Read one unsigned record byte for the existing decimal display routine.
; COM_23.P +$78B0

        org     $00ff78b0


read_record_decimal_byte_com23:
        clr.l     d0
        move.b    (a2)+,d0
