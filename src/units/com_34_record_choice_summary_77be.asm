; Shadowrun Sega CD -- COM_34.P record-choice summary at +0x77BE
;
; Canonical [0x77BE,0x781E), 96 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x6C1E, +0x6CAE enter this routine. Its layout
; and record-choice state match the maintained COM_30 summary path.
; It reads the selected record and calls existing display helpers.
; Record and helper bounds and runtime behavior remain unproven.

        org     $00ff77be

selected_record                equ     $0021abd4
choice_value_a                 equ     $0021ab14
choice_value_b                 equ     $0021ab16
choice_value_c                 equ     $0021ab19
display_tile_attribute         equ     $00ff678a
read_record_choice_data        equ     $00ffb106
copy_record_choice_fields      equ     $00ff7b9a
draw_record_panel_header       equ     $00ff7b4e
lookup_overlay_choice_value    equ     $00ffa880
draw_record_choice_value       equ     $00ff71ec
draw_record_choice_symbol      equ     $00ff7b3a

com_34_record_choice_summary_77be:
        ; Prepare the selected-record choice summary.
        move.w    #$8280,display_tile_attribute.l
        tst.b     $2c(a0)
        beq.b     com_34_record_choice_summary_77be_choice_data_ready
        move.w    #$c280,display_tile_attribute.l
com_34_record_choice_summary_77be_choice_data_ready:
        bsr.w     read_record_choice_data
        lea.l     choice_value_a.l,a1
        bsr.w     copy_record_choice_fields
        move.w    #$c310,d5
        bsr.w     draw_record_panel_header
        move.w    #$c4b0,d5
        clr.b     d0
        move.b    choice_value_b.l,d0
        btst.b    #$1,choice_value_c.l
        beq.b     com_34_record_choice_summary_77be_draw_choice_value
        movea.l   selected_record.l,a1
        add.b     $4a(a1),d0
        bsr.w     lookup_overlay_choice_value
        add.w     d1,d0
com_34_record_choice_summary_77be_draw_choice_value:
        ; Draw the choice value and symbol.
        bsr.w     draw_record_choice_value
        move.w    #$c5b2,d5
        bsr.w     draw_record_choice_symbol
        rts

com_34_record_choice_summary_77be_end:
        ifne    com_34_record_choice_summary_77be_end-$00ff781e
        fail    "com_34_record_choice_summary_77be size changed"
        endif
