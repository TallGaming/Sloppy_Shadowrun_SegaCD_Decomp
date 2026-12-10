; Process one action-record table entry.
; COM_42.P [0x7EA0,0x7EC2); 34 bytes in 6 game images.
; Select the action-record table through $FFC75A and pass 18 bytes
; to the existing value helper. Matched action-range routines use the
; same table. Index and table bounds remain unproven.

        org     $00ff7ea0

action_record_table            equ     $00ffc75a
process_action_record_byte     equ     $00ff7ec2

process_action_record_table_com42:
        ; Select the action-record table entry.
        andi.l    #$ffff,d0
        lea.l     action_record_table.l,a3
        movea.l   (a3,d1.w),a3
        adda.l    d0,a3
        move.w    #$11,d6
process_action_record_table_com42_next_record_byte:
        ; Process the next record byte.
        move.b    (a3)+,d0
        bsr.w     process_action_record_byte
        dbra      d6,process_action_record_table_com42_next_record_byte
        rts

process_action_record_table_com42_end:
        ifne    process_action_record_table_com42_end-process_action_record_table_com42-$22
        fail    "process_action_record_table_com42 size changed"
        endif
