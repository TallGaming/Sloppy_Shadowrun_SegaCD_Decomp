; Prepare the secondary selected-record slot table.
; COM_10.P [0xAF42,0xAF54); 18 bytes in 32 game images.
; Set a count of $18 and pass the selection-list pointer and destination
; table to the existing slot handler. The adjacent matched slot setup
; uses the same record-selection interface. Bounds are unproven.

        org     $00ffaf42

selection_list_pointer         equ     $0021ab8a
selection_slot_table           equ     $0021ab64
process_selection_slots        equ     $00ffaf88

prepare_secondary_selection_slot_table:
        ; Set up the secondary selection-list slot handler.
        move.w    #$18,d1
        movea.l   selection_list_pointer.l,a3
        lea.l     selection_slot_table.l,a4
        bra.b     process_selection_slots

prepare_secondary_selection_slot_table_end:
        ifne    prepare_secondary_selection_slot_table_end-prepare_secondary_selection_slot_table-$12
        fail    "prepare_secondary_selection_slot_table size changed"
        endif
