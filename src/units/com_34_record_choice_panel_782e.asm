; Shadowrun Sega CD -- COM_34.P record-choice panel at +0x782E
;
; Canonical [0x782E,0x7962), 308 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x6AA8, +0x6B86, +0x6BDE enter this routine. Its layout
; and record-choice state match the maintained COM_30 panel path. It
; prepares choice values and draws the existing fields and labels.
; Record and table bounds and runtime behavior remain unproven.

        org     $00ff782e

choice_value_04                equ     $0021ab04
selected_choice                equ     $0021ab06
choice_value_07                equ     $0021ab07
choice_value_08                equ     $0021ab08
choice_result                  equ     $0021ab0d
choice_value_10                equ     $0021ab10
choice_value_12                equ     $0021ab12
display_value_08               equ     $0021ad8e
display_value_10               equ     $0021ad92
display_value_12               equ     $0021ad94
option_buffer                  equ     $0023e801
display_tile_attribute         equ     $00ff678a
record_label_table             equ     $00ff79b8
selected_option                equ     $00ffced4
overlay_display_table          equ     $00ffa7dc
prepare_record_choice_values   equ     $00ffafac
draw_record_panel_header       equ     $00ff7b4e
draw_record_label_bytes        equ     $00ff7b52
draw_first_record_symbol       equ     $00ff7b30
draw_second_record_symbol      equ     $00ff7b3a
draw_record_value              equ     $00ff71ec
lookup_overlay_display_value   equ     $00ffa842
draw_record_indexed_label      equ     $00ff7962
draw_record_label_pair         equ     $00ff7984

com_34_record_choice_panel_782e:
        ; Prepare and draw the record-choice panel.
        bsr.w     prepare_record_choice_values
        move.w    #$c188,d5
        move.w    #$8280,display_tile_attribute.l
        tst.b     $2c(a0)
        beq.b     com_34_record_choice_panel_782e_draw_header
        move.w    #$c280,display_tile_attribute.l
com_34_record_choice_panel_782e_draw_header:
        bsr.w     draw_record_panel_header
        move.w    #$8280,display_tile_attribute.l
        move.w    #$8280,display_tile_attribute.l
        tst.b     $2d(a0)
        beq.b     com_34_record_choice_panel_782e_choice_value_ready
        move.w    #$c280,display_tile_attribute.l
        move.w    selected_option.l,d0
        lea.l     option_buffer.l,a2
        move.b    (a2,d0.w),selected_choice.l
com_34_record_choice_panel_782e_choice_value_ready:
        ; Publish and display the selected choice.
        clr.w     d1
        move.b    selected_choice.l,d1
        mulu.w    #$9,d1
        lea.l     record_label_table.l,a3
        adda.l    d1,a3
        move.w    #$c318,d5
        move.w    #$8,d7
        bsr.w     draw_record_label_bytes
        move.w    #$8280,display_tile_attribute.l
        move.w    #$c41e,d5
        bsr.w     draw_first_record_symbol
        move.w    #$c520,d5
        bsr.w     draw_second_record_symbol
        move.b    choice_value_07.l,d0
        move.w    #$c436,d5
        bsr.w     draw_record_value
        clr.w     d1
        move.b    choice_value_04.l,d1
        lea.l     overlay_display_table.l,a4
        move.b    (a4,d1.w),d0
        move.l    choice_value_08.l,display_value_08.l
        move.w    choice_value_10.l,display_value_10.l
        move.b    choice_value_12.l,display_value_12.l
        movem.l   d0,-(a7)
        bsr.w     lookup_overlay_display_value
        movem.l   (a7)+,d0
        add.w     d1,d0
        move.w    #$c536,d5
        bsr.w     draw_record_value
        move.b    choice_result.l,d0
        move.w    #$c61e,d5
        bsr.w     draw_record_value
        lea.l     choice_value_08.l,a4
        move.w    #$c88a,d5
        move.w    #$3,d6
com_34_record_choice_panel_782e_draw_first_label_loop:
        ; Draw the first group of labels.
        move.b    (a4)+,d0
        bsr.w     draw_record_indexed_label
        addi.w    #$100,d5
        dbra      d6,com_34_record_choice_panel_782e_draw_first_label_loop
        lea.l     choice_value_10.l,a4
        move.w    #$c8a8,d5
        move.w    #$2,d6
com_34_record_choice_panel_782e_draw_second_label_loop:
        ; Draw the second group of labels.
        move.b    (a4)+,d0
        cmpi.b    #$ff,d0
        bne.b     com_34_record_choice_panel_782e_draw_one_label
        bsr.w     draw_record_label_pair
        bra.b     com_34_record_choice_panel_782e_advance_second_label
com_34_record_choice_panel_782e_draw_one_label:
        bsr.w     draw_record_indexed_label
com_34_record_choice_panel_782e_advance_second_label:
        addi.w    #$100,d5
        dbra      d6,com_34_record_choice_panel_782e_draw_second_label_loop
        rts

com_34_record_choice_panel_782e_end:
        ifne    com_34_record_choice_panel_782e_end-$00ff7962
        fail    "com_34_record_choice_panel_782e size changed"
        endif
