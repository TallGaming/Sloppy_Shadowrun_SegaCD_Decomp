; Shadowrun Sega CD -- COM_68.P exchange the selected record slot
;
; Canonical [0x75CA,0x75FE), 52 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x6F3A enter this routine.
; The layout and game-record or grid data match the maintained exchange_selected_record_slot path.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff75ca

option_buffer          equ     $0023e800
selected_option                equ     $00ffced8
slot_table_pointer             equ     $00ffcff0
selected_record        equ     $0021abd4

com_68_exchange_selected_record_slot_75ca:
        lea     option_buffer.l,a2
        move.w  selected_option.l,d0
        lsl.w   #1,d0
        clr.w   d1
        move.b  0(a2,d0.w),d1
        movea.l slot_table_pointer.l,a3
        subq.b  #1,0(a3,d1.w)
        movea.l selected_record.l,a1
        clr.w   d2
        move.b  $5b(a1),d2
        addq.b  #1,0(a3,d2.w)
        move.b  d1,$5b(a1)
        rts

com_68_exchange_selected_record_slot_75ca_end:
        ifne    com_68_exchange_selected_record_slot_75ca_end-com_68_exchange_selected_record_slot_75ca-$34
        fail    "selected record slot exchange size changed"
        endif
