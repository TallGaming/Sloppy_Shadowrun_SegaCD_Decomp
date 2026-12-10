; Shadowrun Sega CD -- Draw fields selected by the current record type.
;
; Reference COM_23.P [0x7648,0x7670), 40 bytes in two game images.
; Both occurrences have mapped direct callers. Named selected-record,
; action and grid fields support the game-code provenance.
; Relative helper targets are mapped in both occurrences.
; Record, table and buffer bounds and runtime behavior remain unproven.

        org     $00ff7648

selected_record                equ     $00ffc3b4
draw_first_record_status_values_com23_entry equ     $00ff7670
existing_action_helper_76a6    equ     $00ff76a6
draw_second_record_status_values_com23_entry equ     $00ff76b6

draw_selected_record_type_fields_com23_7648:
        ; Draw fields selected by the current record type.
        movea.l   selected_record.l,a1
        bsr.w     draw_first_record_status_values_com23_entry
        cmpi.b    #$2,$7a(a1)
        bcs.b     .finish
        cmpi.b    #$4,$7a(a1)
        bcc.b     .finish
        beq.b     .draw_alternate_field
        bsr.w     draw_second_record_status_values_com23_entry
        bra.b     .finish
.draw_alternate_field:
        bsr.w     existing_action_helper_76a6
.finish:
        rts

draw_selected_record_type_fields_com23_7648_end:
        ifne    draw_selected_record_type_fields_com23_7648_end-$00ff7670
        fail    "draw_selected_record_type_fields_com23_7648 size changed"
        endif
