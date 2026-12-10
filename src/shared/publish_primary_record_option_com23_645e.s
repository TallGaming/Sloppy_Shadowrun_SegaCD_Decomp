; Shadowrun Sega CD -- Store the primary selected option in the selected record.
;
; Reference COM_23.P [0x645E,0x6482), 36 bytes in two game images.
; Both occurrences have mapped direct callers. Named selected-record,
; action and grid fields support the game-code provenance.
; Relative helper targets are mapped in both occurrences.
; Record, table and buffer bounds and runtime behavior remain unproven.

        org     $00ff645e

primary_option_buffer          equ     $00ffc326
selected_record                equ     $00ffc3b4
primary_option_value           equ     $00ffc3cc
primary_selected_option        equ     $00ffc618

publish_primary_record_option_com23_645e:
        ; Store the primary selected option in the selected record.
        move.w    primary_selected_option.l,d0
        lea.l     primary_option_buffer.l,a2
        clr.w     d1
        move.b    (a2,d0.w),d1
        movea.l   selected_record.l,a1
        move.b    d1,$7d(a1)
        move.w    d1,primary_option_value.l
        rts

publish_primary_record_option_com23_645e_end:
        ifne    publish_primary_record_option_com23_645e_end-$00ff6482
        fail    "publish_primary_record_option_com23_645e size changed"
        endif
