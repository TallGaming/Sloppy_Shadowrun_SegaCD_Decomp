; Shadowrun Sega CD -- Update the selected record-choice value and choice table.
;
; Reference COM_23.P [0x85A8,0x85D0), 40 bytes in two game images.
; Both occurrences have mapped direct callers. Named selected-record,
; action and grid fields support the game-code provenance.
; Relative helper targets are mapped in both occurrences.
; Record, table and buffer bounds and runtime behavior remain unproven.

        org     $00ff85a8

choice_index                   equ     $00ffc2b8
choice_subindex                equ     $00ffc2ba
choice_value_table             equ     $00ffc2be
secondary_option_buffer        equ     $00ffc32e

update_record_choice_value_com23_85a8:
        ; Update the selected record-choice value and choice table.
        move.w    $40(a0),d0
        lea.l     secondary_option_buffer.l,a2
        clr.w     d1
        move.b    (a2,d0.w),d1
        move.w    d1,choice_subindex.l
        move.w    choice_index.l,d0
        lea.l     choice_value_table.l,a2
        move.b    d1,(a2,d0.w)
        rts

update_record_choice_value_com23_85a8_end:
        ifne    update_record_choice_value_com23_85a8_end-$00ff85d0
        fail    "update_record_choice_value_com23_85a8 size changed"
        endif
