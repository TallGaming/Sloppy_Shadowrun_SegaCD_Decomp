; Shadowrun Sega CD -- process an action-record table entry.
;
; Reference COM_23.P [0x7A8A,0x7AAC), 34 bytes; 2 exact game occurrence(s).
; All occurrences have mapped direct callers. The maintained game-record
; layout and named data match the existing process_action_record_table_com42 path.
; Relative helper targets are verified at each mapped occurrence.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff7a8a

action_record_table            equ     $00ffc6c0
process_action_record_byte     equ     $00ff7aac

process_action_record_table_com_23_7a8a:
        ; Select the action-record table entry.
        andi.l    #$ffff,d0
        lea.l     action_record_table.l,a3
        movea.l   (a3,d1.w),a3
        adda.l    d0,a3
        move.w    #$11,d6
process_action_record_table_com_23_7a8a_next_record_byte:
        ; Process the next record byte.
        move.b    (a3)+,d0
        bsr.w     process_action_record_byte
        dbra      d6,process_action_record_table_com_23_7a8a_next_record_byte
        rts

process_action_record_table_com_23_7a8a_end:
        ifne    process_action_record_table_com_23_7a8a_end-process_action_record_table_com_23_7a8a-$22
        fail    "process_action_record_table_com_23_7a8a size changed"
        endif
