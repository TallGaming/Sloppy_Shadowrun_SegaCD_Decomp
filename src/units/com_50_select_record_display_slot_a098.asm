; Shadowrun Sega CD -- com 50 select record display slot a098.
;
; Reference COM_50.P [0xA098,0xA0B6), 30 bytes in
; 1 game occurrence(s). Every occurrence has a mapped direct caller.
; Selected-record, action, option or grid state establishes game provenance.
; Referenced helpers and data remain separate. Bounds and runtime are unproven.

        org     $00ffa098

selected_record_value          equ     $0021aae4
record_display_pointer_table   equ     $00ffce8e
selected_slot_table            equ     $00ffa0b6
copy_and_mark_display_slot     equ     $00ff3474

com_50_select_record_display_slot_a098:
        ; Select record display data and pass it to the existing slot helper.
        move.w  selected_record_value.l,d1
        clr.w   d0
        move.b  selected_slot_table(pc,d1.w),d0
        lsl.w   #5,d0
        movea.l record_display_pointer_table.l,a2
        adda.w  d0,a2
        move.b  #3,d0
        bra.w   copy_and_mark_display_slot

com_50_select_record_display_slot_a098_end:
        ifne    com_50_select_record_display_slot_a098_end-$00ffa0b6
        fail    "com_50_select_record_display_slot_a098 size changed"
        endif
