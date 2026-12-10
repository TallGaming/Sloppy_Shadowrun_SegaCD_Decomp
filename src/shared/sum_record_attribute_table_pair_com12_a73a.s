; Shadowrun Sega CD -- sum record attribute table pair com12 a73a.
;
; Reference COM_12.P [0xA73A,0xA762), 40 bytes.
; All 2 exact game occurrences have mapped direct callers.
; Matched record, option or grid data establishes game-code provenance.
; Table, record and display bounds remain unproven.

        org     $00ffa73a

record_attribute_table        equ     $00ffa5d8

sum_record_attribute_table_pair_com12_a73a:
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

sum_record_attribute_table_pair_com12_a73a_end:
        ifne    sum_record_attribute_table_pair_com12_a73a_end-$00ffa762
        fail    "sum_record_attribute_table_pair_com12_a73a size changed"
        endif
