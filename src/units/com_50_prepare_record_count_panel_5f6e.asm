; Shadowrun Sega CD -- prepare a selected-record count panel.
;
; Reference COM_50.P [0x5F6E,0x5F86), 24 bytes; 1 exact game occurrence(s).
; All occurrences have mapped direct callers. The maintained game-record
; layout and named data match the existing prepare_record_count_panel path.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff5f6e

display_pointer_table   equ     $00ffce86

com_50_prepare_record_count_panel_5f6e:
        movea.l display_pointer_table.l,a3
        movea.l 0(a3,d0.w),a3
        move.w  d5,$08(a3)
        addi.w  #$0014,d5
        lsr.w   #2,d0
        bra.w   com_50_prepare_record_count_panel_5f6e-$2fda

com_50_prepare_record_count_panel_5f6e_end:
        ifne    com_50_prepare_record_count_panel_5f6e_end-com_50_prepare_record_count_panel_5f6e-$18
        fail    "record count panel preparation size changed"
        endif
