; Shadowrun Sega CD -- sum record attribute table pair com62 a76e.
;
; Reference COM_62.P [0xA76E,0xA796), 40 bytes.
; All 2 exact game occurrences have mapped direct callers.
; Matched record, option or grid data establishes game-code provenance.
; Table, record and display bounds remain unproven.

        org     $00ffa76e

record_attribute_table        equ     $00ffa60c

sum_record_attribute_table_pair_com62_a76e:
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

sum_record_attribute_table_pair_com62_a76e_end:
        ifne    sum_record_attribute_table_pair_com62_a76e_end-$00ffa796
        fail    "sum_record_attribute_table_pair_com62_a76e size changed"
        endif
