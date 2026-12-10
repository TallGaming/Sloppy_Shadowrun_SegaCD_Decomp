; Test a COM_23-family record-search grid value against the scene limit.
; Carry is clear for a nonzero low byte no greater than the incremented limit.

        org     $00ffa808

record_search_limit     equ $00ffc378

test_record_search_cell_threshold_com23:
        move.w  (a1),d0
        andi.w  #$ff,d0
        beq.b   test_record_search_cell_threshold_com23_reject
        move.w  record_search_limit.l,d1
        addq.w  #1,d1
        cmp.w   d0,d1
        bcs.b   test_record_search_cell_threshold_com23_reject
        andi.w  #$fffe,sr
        rts

test_record_search_cell_threshold_com23_reject:
        ori.w   #1,sr
        rts
