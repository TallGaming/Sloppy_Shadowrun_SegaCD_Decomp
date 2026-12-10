; Shadowrun Sega CD -- COM_68.P select a record panel display base
;
; Canonical [0x6476,0x64CC), 86 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x57C4, +0x6020, +0x605C, +0x6092, +0x6138, +0x61A2, +0x61C0, +0x61EA, +0x6208, +0x6280, +0x62D4, +0x6398, +0x6428, +0x6764 enter this routine.
; The layout and game-record or grid data match the maintained select_record_panel_base path.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff6476

first_panel_index       equ     $0021ac38
second_panel_index      equ     $0021ac3a
view_flags                     equ     $00ffcfd0
panel_base_table        equ     com_68_select_record_panel_base_6476+$56

com_68_select_record_panel_base_6476:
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

com_68_select_record_panel_base_6476_end:
        ifne    com_68_select_record_panel_base_6476_end-com_68_select_record_panel_base_6476-$56
        fail    "record panel base size changed"
        endif
