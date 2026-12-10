; Sum two record action-table entries for COM_53.
; COM_53.P [0x9B84,0x9BAC); 40 bytes in 3 game images.
; Use record bytes +$73 and +$74 to select table bytes, add them
; modulo 256, and return the zero-extended result in D1. Matched
; record-action calculations call this helper. Table bounds are unproven.

        org     $00ff9b84

record_action_table            equ     $00ff98f2

sum_record_action_table_entries_com53:
        ; Read and sum the two record action-table values.
        movem.l   d0/a2,-(a7)
        lea.l     record_action_table.l,a2
        clr.w     d0
        move.b    $74(a1),d0
        move.b    (a2,d0.w),d1
        clr.w     d0
        move.b    $73(a1),d0
        add.b     (a2,d0.w),d1
        andi.w    #$ff,d1
        movem.l   (a7)+,d0/a2
        rts

sum_record_action_table_entries_com53_end:
        ifne    sum_record_action_table_entries_com53_end-sum_record_action_table_entries_com53-$28
        fail    "sum_record_action_table_entries_com53 size changed"
        endif
