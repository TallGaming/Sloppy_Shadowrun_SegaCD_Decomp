; Select field eight in the 22-byte action table and continue in the table handler.
; COM_23.P +$7A82. 8 copies.

        org     $00ff7a82


select_action_record_stride_com23_7a82:
        mulu.w    #$16,d0
        move.w    #$8,d1
