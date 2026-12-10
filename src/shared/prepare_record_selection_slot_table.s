; Prepare the selected-record slot table.
; COM_10.P [0xAF30,0xAF42); 18 bytes in 32 game images.
; Set a count of $1A and pass the selection-list pointer and destination
; table to the existing slot handler. A matched selection-list transfer
; calls this routine. Table bounds remain unproven.

        org     $00ffaf30

selection_list_pointer         equ     $0021ab8e
selection_slot_table           equ     $0021ab3c
process_selection_slots        equ     $00ffaf88

prepare_record_selection_slot_table:
        ; Set up the selection-list slot handler.
        move.w    #$1a,d1
        movea.l   selection_list_pointer.l,a3
        lea.l     selection_slot_table.l,a4
        bra.b     process_selection_slots

prepare_record_selection_slot_table_end:
        ifne    prepare_record_selection_slot_table_end-prepare_record_selection_slot_table-$12
        fail    "prepare_record_selection_slot_table size changed"
        endif
