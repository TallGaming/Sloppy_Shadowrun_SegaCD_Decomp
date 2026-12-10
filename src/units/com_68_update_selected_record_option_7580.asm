; Shadowrun Sega CD -- COM_68.P update the selected record option
;
; Canonical [0x7580,0x75CA), 74 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x6E46 enter this routine.
; The layout and game-record or grid data match the maintained update_selected_record_option path.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff7580

option_buffer          equ     $0023e800
selected_option                equ     $00ffced8
option_table_pointer           equ     $00ffcfec
selected_record        equ     $0021abd4
record_category        equ     $0021ab06

com_68_update_selected_record_option_7580:
        lea     option_buffer.l,a2
        move.w  selected_option.l,d0
        lsl.w   #1,d0
        clr.w   d1
        move.b  0(a2,d0.w),d1
        move.b  d1,d2
        movea.l option_table_pointer.l,a3
        andi.w  #$ff,d1
        lsl.w   #2,d1
        ori.b   #$80,0(a3,d1.w)
        movea.l selected_record.l,a1
        clr.w   d3
        move.b  $5a(a1),d3
        lsl.w   #2,d3
        andi.b  #$7f,0(a3,d3.w)
        move.b  d2,$5a(a1)
        move.b  record_category.l,$77(a1)
        rts

com_68_update_selected_record_option_7580_end:
        ifne    com_68_update_selected_record_option_7580_end-com_68_update_selected_record_option_7580-$4a
        fail    "selected record option update size changed"
        endif
