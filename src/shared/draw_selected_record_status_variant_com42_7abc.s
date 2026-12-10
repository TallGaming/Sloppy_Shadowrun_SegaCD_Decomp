; Shadowrun Sega CD -- draw selected record status variant com42 7abc.
;
; Reference COM_42.P [0x7ABC,0x7ACC), 16 bytes;
; 6 exact game occurrences have mapped direct callers.
; The matched record-action or option path establishes game-code provenance.

        org     $00ff7abc

record_status_value           equ     $00ffc79c
draw_status_value             equ     $00ff7b02

draw_selected_record_status_variant_com42_7abc:
        ; Draw the selected-record status value at its display position.
        clr.w   d4
        move.b  record_status_value.l,d4
        move.w  #$c89e,d5
        bsr.w   draw_status_value
        ; Continue at the separately mapped status routine at +$10.

draw_selected_record_status_variant_com42_7abc_end:
        ifne    draw_selected_record_status_variant_com42_7abc_end-$00ff7acc
        fail    "draw_selected_record_status_variant_com42_7abc size changed"
        endif
