; Shadowrun Sega CD -- sum record attribute table pair com60 a76c.
;
; Reference COM_60.P [0xA76C,0xA794), 40 bytes.
; All 2 exact game occurrences have mapped direct callers.
; Matched record, option or grid data establishes game-code provenance.
; Table, record and display bounds remain unproven.

        org     $00ffa76c

record_attribute_table        equ     $00ffa60a

sum_record_attribute_table_pair_com60_a76c:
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

sum_record_attribute_table_pair_com60_a76c_end:
        ifne    sum_record_attribute_table_pair_com60_a76c_end-$00ffa794
        fail    "sum_record_attribute_table_pair_com60_a76c size changed"
        endif
