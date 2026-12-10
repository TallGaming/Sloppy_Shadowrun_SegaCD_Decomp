; Update a selected record and the associated option-table flags.
; COM_10.P [0x7334,0x737E); 74 bytes in 31 overlays.
; Uses the selected entry from a two-byte option list. Table and record
; bounds remain unproven.

        org     $00ff7334

option_buffer          equ     $0023e800
selected_option        equ     $00ffced4
option_table_pointer   equ     $00ffcfea
selected_record        equ     $0021abd4
record_category        equ     $0021ab06

update_selected_record_option:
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

update_selected_record_option_end:
        ifne    update_selected_record_option_end-update_selected_record_option-$4a
        fail    "selected record option update size changed"
        endif
