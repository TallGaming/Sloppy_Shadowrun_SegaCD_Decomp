; Select a result word for the active record and action mode.
; COM_60.P, COM_64.P at +$5ADC. Only the code ranges below belong to this unit.

        org     $00ff5adc

action_mode             equ     $0021abec
result_table            equ     $00ffa5fc
primary_value           equ     $0021ac00
alternate_value         equ     $0021ac02
first_score             equ     $0021abf4
second_score            equ     $0021abf6
comparison_score        equ     $0021abf8
selected_record         equ     $0021abda
other_record            equ     $0021abde

select_action_result_com_60:
        cmpi.w  #1,action_mode.l
        beq.w   modes_one_two
        cmpi.w  #2,action_mode.l
        beq.w   modes_one_two
        cmpi.w  #3,action_mode.l
        beq.w   mode_three
        cmpi.w  #4,action_mode.l
        beq.w   mode_four
        rts

        ds.b    20214     ; Preserve [$5B0E,$AA04).

; Modes 1 and 2 use half the score difference. A negative index
; leaves both words clear. The positive path adds only the low byte.
modes_one_two:
        clr.w   primary_value.l
        clr.w   alternate_value.l
        move.w  first_score.l,d0
        bne.b   .compare
        rts
.compare:
        cmp.w   comparison_score.l,d0
        bcc.b   .nonnegative
        move.w  comparison_score.l,d1
        sub.w   first_score.l,d1
        lsr.w   #1,d1
        clr.w   d0
        move.b  $21ab03.l,d0
        sub.w   d1,d0
        bpl.b   .lookup
        rts
.nonnegative:
        sub.w   comparison_score.l,d0
        lsr.w   #1,d0
        add.b   $21ab03.l,d0
        cmpi.w  #4,d0
        bcs.b   .lookup
        move.w  #3,d0
.lookup:
        lea     result_table.l,a2
        clr.w   d1
        move.b  (a2,d0.w),d1
        move.w  d1,primary_value.l
        rts

        ds.b    218     ; Preserve [$AA6A,$AB44).

; Mode 3 limits the adjusted difference before subtracting half
; the comparison word. Record flags select the destination word.
mode_three:
        clr.w   primary_value.l
        clr.w   alternate_value.l
        move.w  first_score.l,d2
        sub.w   second_score.l,d2
        move.w  d2,d0
        bne.b   .adjust
        rts
.adjust:
        lsr.w   #1,d2
        add.w   $21aafa.l,d2
        cmpi.w  #4,d2
        bcs.b   .subtract
        move.w  #3,d2
.subtract:
        move.w  comparison_score.l,d1
        lsr.w   #1,d1
        sub.w   d1,d2
        bpl.b   .lookup
        rts
.lookup:
        clr.w   d1
        lea     result_table.l,a2
        move.b  (a2,d2.w),d1
        movea.l other_record.l,a2
        tst.b   $78(a2)
        beq.b   .primary
        movea.l selected_record.l,a2
        cmpi.b  #4,$44(a2)
        beq.b   .primary
        tst.b   $5b(a2)
        beq.b   .alternate
.primary:
        move.w  d1,primary_value.l
        rts
.alternate:
        move.w  d1,alternate_value.l
        rts

        ds.b    292     ; Preserve [$ABBE,$ACE2).

; Mode 4 applies its own base byte and caps the table index at 3.
mode_four:
        clr.w   primary_value.l
        clr.w   alternate_value.l
        move.w  first_score.l,d0
        bne.b   .compare
        rts
.compare:
        cmp.w   comparison_score.l,d0
        bcc.b   .nonnegative
        rts
.nonnegative:
        sub.w   comparison_score.l,d0
        lsr.w   #1,d0
        clr.w   d1
        move.b  $21ab53.l,d1
        add.w   d1,d0
.limit:
        cmpi.w  #4,d0
        bcs.b   .lookup
        move.w  #3,d0
.lookup:
        clr.w   d1
        lea     result_table.l,a2
        move.b  (a2,d0.w),d1
        movea.l other_record.l,a2
        tst.b   $78(a2)
        beq.b   .primary
        cmpi.w  #5,$21aae4.l
        beq.b   .alternate
.primary:
        move.w  d1,primary_value.l
        rts
.alternate:
        move.w  d1,alternate_value.l
        rts
