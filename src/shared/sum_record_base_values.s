; Store two byte fields from the selected record and their word sum.

        org     $00ffad54

current_record          equ $0021abda
record_value_total      equ $0021abfa
record_value_a          equ $0021abfc
record_value_b          equ $0021abfe

sum_record_base_values:
        movea.l current_record.l,a1
        clr.w   d0
        move.b  $4d(a1),d0
        clr.w   d1
        move.b  $74(a1),d1
        move.w  d0,record_value_a.l
        move.w  d1,record_value_b.l
        add.w   d1,d0
        move.w  d0,record_value_total.l
        rts
