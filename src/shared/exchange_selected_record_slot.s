; Update slot counts when the selected record changes slots.
; COM_10.P [0x737E,0x73B2); 52 bytes in 31 overlays.
; The selected option list provides the new slot. The table and selected
; record bounds, and arithmetic underflow behavior, remain unproven.

        org     $00ff737e

option_buffer          equ     $0023e800
selected_option        equ     $00ffced4
slot_table_pointer     equ     $00ffcfee
selected_record        equ     $0021abd4

exchange_selected_record_slot:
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

exchange_selected_record_slot_end:
        ifne    exchange_selected_record_slot_end-exchange_selected_record_slot-$34
        fail    "selected record slot exchange size changed"
        endif
