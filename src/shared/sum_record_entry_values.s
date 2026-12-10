; Sum two fields from up to seven selected record-table entries.
; Negative and zero entry IDs do not contribute. Store the second sum byte.

        org     $00ffa606

record_entry_ids        equ $0021ad8e
record_entry_table      equ $0021ab92
record_entry_sum        equ $0021ab2b

sum_record_entry_values:
        lea.l   record_entry_ids.l,a2
        clr.w   d1
        clr.w   d2
        movea.l record_entry_table.l,a3
        move.w  #$18,d5
        move.w  #6,d6

sum_record_entry_values_loop:
        clr.w   d0
        move.b  (a2)+,d0
        bmi.b   sum_record_entry_values_next
        beq.b   sum_record_entry_values_next
        mulu.w  d5,d0
        add.b   $14(a3,d0.w),d1
        add.b   $15(a3,d0.w),d2

sum_record_entry_values_next:
        dbra    d6,sum_record_entry_values_loop
        move.b  d2,record_entry_sum.l
        rts
