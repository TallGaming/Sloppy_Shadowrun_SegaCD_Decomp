; Prepare a display record for a record-count panel.
; COM_10.P [0x5F1E,0x5F36); 24 bytes in 30 overlays.
; D0.W indexes the display pointer table at $FFCE86. Write D5.W to
; the selected record at +$08, add $14 to D5, divide D0.W by four,
; and tail-call the existing display helper. Bounds are not established.

        org     $00ff5f1e

display_pointer_table   equ     $00ffce86

prepare_record_count_panel:
        movea.l display_pointer_table.l,a3
        movea.l 0(a3,d0.w),a3
        move.w  d5,$08(a3)
        addi.w  #$0014,d5
        lsr.w   #2,d0
        bra.w   prepare_record_count_panel-$2f8a

prepare_record_count_panel_end:
        ifne    prepare_record_count_panel_end-prepare_record_count_panel-$18
        fail    "record count panel preparation size changed"
        endif
