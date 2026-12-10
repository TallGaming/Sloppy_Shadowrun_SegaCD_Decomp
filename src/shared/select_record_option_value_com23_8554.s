; Shadowrun Sega CD -- Select a value from the record-option buffer.
;
; Reference COM_23.P [0x8554,0x856C), 24 bytes in two game images.
; Both occurrences have mapped direct callers. Named selected-record,
; action and grid fields support the game-code provenance.
; Relative helper targets are mapped in both occurrences.
; Record, table and buffer bounds and runtime behavior remain unproven.

        org     $00ff8554

choice_index                   equ     $00ffc2b8
primary_option_buffer          equ     $00ffc326

select_record_option_value_com23_8554:
        ; Select a value from the record-option buffer.
        move.w    $40(a0),d0
        lea.l     primary_option_buffer.l,a2
        clr.w     d1
        move.b    (a2,d0.w),d1
        move.w    d1,choice_index.l
        rts

select_record_option_value_com23_8554_end:
        ifne    select_record_option_value_com23_8554_end-$00ff856c
        fail    "select_record_option_value_com23_8554 size changed"
        endif
