; Sum two action values from the selected record.
; COM_12.P, COM_13.P at +$5922. Only the code ranges below belong to this unit.

        org     $00ff5922

action_mode             equ     $0021abec
mode_four               equ     $00ffac28
field_offsets           equ     $00ffa992
first_component         equ     $0021abfc
second_component        equ     $0021abfe
total_value             equ     $0021abfa

sum_action_components_com_12:
        cmpi.w  #1,action_mode.l
        beq.w   modes_one_two
        cmpi.w  #2,action_mode.l
        beq.w   modes_one_two
        cmpi.w  #3,action_mode.l
        beq.w   mode_three
        cmpi.w  #4,action_mode.l
        beq.w   mode_four
        rts

        ds.b    20494     ; Preserve [$5954,$A962).

; A1 identifies the selected record. The table after this return
; supplies the byte offset relative to field $54. Preserve the table.
modes_one_two:
        clr.w   d0
        move.b  $21ab04.l,d0
        clr.w   d1
        move.b  field_offsets(pc,d0.w),d1
        clr.w   d0
        move.b  $54(a1,d1.w),d0
        clr.w   d1
        move.b  $71(a1),d1
        move.w  d0,first_component.l
        move.w  d1,second_component.l
        add.w   d1,d0
        move.w  d0,total_value.l
        rts

        ds.b    312     ; Preserve [$A992,$AACA).

; Mode 3 uses field $52 directly. Mode 4 branches to a separate unit.
mode_three:
        clr.w   d0
        move.b  $52(a1),d0
        clr.w   d1
        move.b  $71(a1),d1
        move.w  d0,first_component.l
        move.w  d1,second_component.l
        add.w   d1,d0
        move.w  d0,total_value.l
        rts
