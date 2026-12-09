; Select a record panel's display base from a PC-relative word table.
; COM_10.P [0x6176,0x61CC), 86 bytes in 31 COM overlays.
;
; Input: D5.W selects a panel. Values 1..4 select the corresponding
; cases below; all other values use $21AC38. Case 1 uses $21AC3A.
; Cases 2..4 use the view flags at $FFCFCE. Each selected word is
; doubled and indexes one of four adjacent tables at entry+$56..+$75.
; Output: D5.W is the selected table word. D5 and condition codes change;
; the other registers are preserved. The 32 table bytes match in every
; copy, but the inputs are not proven to stay within those tables.

        org     $00ff6176

first_panel_index       equ     $0021ac38
second_panel_index      equ     $0021ac3a
view_flags              equ     $00ffcfce
panel_base_table        equ     select_record_panel_base+$56

select_record_panel_base:
        subq.w  #1,d5
        beq.b   .second_panel
        subq.w  #1,d5
        beq.b   .third_panel
        subq.w  #1,d5
        beq.b   .fourth_panel
        subq.w  #1,d5
        beq.b   .fifth_panel
        move.w  first_panel_index.l,d5
        lsl.w   #1,d5
        move.w  panel_base_table(pc,d5.w),d5
        rts
.second_panel:
        move.w  second_panel_index.l,d5
        lsl.w   #1,d5
        move.w  panel_base_table(pc,d5.w),d5
        rts
.third_panel:
        move.w  view_flags.l,d5
        lsl.w   #1,d5
        move.w  panel_base_table+8(pc,d5.w),d5
        rts
.fourth_panel:
        move.w  view_flags.l,d5
        lsl.w   #1,d5
        move.w  panel_base_table+16(pc,d5.w),d5
        rts
.fifth_panel:
        move.w  view_flags.l,d5
        lsl.w   #1,d5
        move.w  panel_base_table+24(pc,d5.w),d5
        rts

select_record_panel_base_end:
        ifne    select_record_panel_base_end-select_record_panel_base-$56
        fail    "record panel base size changed"
        endif
