; Shadowrun Sega CD -- Store the secondary selected option in the selected record.
;
; Reference COM_23.P [0x64BE,0x64E6), 40 bytes in two game images.
; Both occurrences have mapped direct callers. Named selected-record,
; action and grid fields support the game-code provenance.
; Relative helper targets are mapped in both occurrences.
; Record, table and buffer bounds and runtime behavior remain unproven.

        org     $00ff64be

secondary_option_buffer        equ     $00ffc32e
selected_record                equ     $00ffc3b4
secondary_selected_option      equ     $00ffc61a
scene_state_index              equ     $00ffc622

publish_secondary_record_option_com23_64be:
        ; Store the secondary selected option in the selected record.
        move.w    secondary_selected_option.l,d0
        lea.l     secondary_option_buffer.l,a2
        clr.w     d1
        move.b    (a2,d0.w),d1
        movea.l   selected_record.l,a1
        move.b    d1,$7e(a1)
        andi.w    #$ff,d1
        move.w    d1,scene_state_index.l
        rts

publish_secondary_record_option_com23_64be_end:
        ifne    publish_secondary_record_option_com23_64be_end-$00ff64e6
        fail    "publish_secondary_record_option_com23_64be size changed"
        endif
