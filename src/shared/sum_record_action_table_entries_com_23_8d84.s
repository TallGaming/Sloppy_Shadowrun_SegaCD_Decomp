; Shadowrun Sega CD -- sum entries from a record action table.
;
; Reference COM_23.P [0x8D84,0x8DAC), 40 bytes; 2 exact game occurrence(s).
; All occurrences have mapped direct callers. The maintained game-record
; layout and named data match the existing sum_record_action_table_entries_com42 path.
; Relative helper targets are verified at each mapped occurrence.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff8d84

record_action_table            equ     $00ff8af2

sum_record_action_table_entries_com_23_8d84:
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

sum_record_action_table_entries_com_23_8d84_end:
        ifne    sum_record_action_table_entries_com_23_8d84_end-sum_record_action_table_entries_com_23_8d84-$28
        fail    "sum_record_action_table_entries_com_23_8d84 size changed"
        endif
