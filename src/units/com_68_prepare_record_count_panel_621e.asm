; Shadowrun Sega CD -- prepare a selected-record count panel.
;
; Reference COM_68.P [0x621E,0x6236), 24 bytes; 1 exact game occurrence(s).
; All occurrences have mapped direct callers. The maintained game-record
; layout and named data match the existing prepare_record_count_panel path.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff621e

display_pointer_table   equ     $00ffce86

com_68_prepare_record_count_panel_621e:
        movea.l display_pointer_table.l,a3
        movea.l 0(a3,d0.w),a3
        move.w  d5,$08(a3)
        addi.w  #$0014,d5
        lsr.w   #2,d0
        bra.w   com_68_prepare_record_count_panel_621e-$3036

com_68_prepare_record_count_panel_621e_end:
        ifne    com_68_prepare_record_count_panel_621e_end-com_68_prepare_record_count_panel_621e-$18
        fail    "record count panel preparation size changed"
        endif
