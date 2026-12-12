; Prepare the selected record fields for the action panel.
; COM_62.P, COM_63.P at +$57A4. Only the code ranges below belong to this unit.

        org     $00ff57a4

action_mode             equ     $0021abec
selected_record         equ     $0021abda
select_aux_buffers      equ     $00ffafda
load_choice_values      equ     $00ffadf4
choice_table            equ     $00ffa624
find_category           equ     $00ffa68a
prepare_primary_table   equ     $00ffaf4e
prepare_option_table    equ     $00ffaf84
choice_count            equ     $0021abe6
record_value            equ     $00ffce00

prepare_action_choice_com_62:
        movea.l selected_record.l,a1
        cmpi.w  #1,action_mode.l
        beq.w   modes_one_two
        cmpi.w  #2,action_mode.l
        beq.w   modes_one_two
        cmpi.w  #3,action_mode.l
        beq.w   mode_three
        cmpi.w  #4,action_mode.l
        beq.w   mode_four
        rts

        ds.b    20422     ; Preserve [$57DC,$A7A2).

; Copy the selected choice fields to the panel buffer. When the
; override word is set the panel uses a single choice.
modes_one_two:
        bsr.w   select_aux_buffers
        move.b  $5a(a1),d0
        bsr.w   load_choice_values
        move.l  $21ab08.l,$21ad8e.l
        move.w  $21ab10.l,$21ad92.l
        move.b  $21ab12.l,$21ad94.l
        clr.w   d0
        move.b  $21ab0d.l,d0
        move.w  d0,choice_count.l
        tst.w   $21ac18.l
        beq.b   .lookup
        move.w  #1,choice_count.l
.lookup:
        clr.w   d2
        move.b  $21ab04.l,d2
        lea     choice_table.l,a2
        clr.w   d0
        move.b  (a2,d2.w),d0
        move.w  d0,record_value.l
        bsr.w   find_category
        add.w   d1,record_value.l
        rts

        ds.b    604     ; Preserve [$A810,$AA6C).

; Mode 3 selects the primary table by record byte $5B.
mode_three:
        bsr.w   select_aux_buffers
        clr.w   d0
        move.b  $5b(a1),d0
        bsr.w   prepare_primary_table
        move.b  $21ab16.l,$21aaf9.l
        move.b  $21ab17.l,$21aafb.l
        move.w  #4,$21aafc.l
        move.w  #1,record_value.l
        rts

        ds.b    288     ; Preserve [$AAA0,$ABC0).

; Mode 4 obtains its value from the selected option detail.
mode_four:
        move.w  $21aae4.l,d0
        bsr.w   prepare_option_table
        clr.w   d1
        move.b  $21ab55.l,d1
        move.w  d1,record_value.l
        rts
