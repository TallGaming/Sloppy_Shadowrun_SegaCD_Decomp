; Shadowrun Sega CD -- find record option index com23 8524.
;
; Reference COM_23.P [0x8524,0x8554), 48 bytes;
; 2 exact game occurrences have mapped direct callers.
; The matched record-action or option path establishes game-code provenance.

        org     $00ff8524

selected_option_value         equ     $00ffc2b8
option_value_list             equ     $00ffc326

find_record_option_index_com23_8524:
        ; Find the selected value in the terminated option list.
        move.w  selected_option_value.l,d0
        lea.l   option_value_list.l,a2
        clr.w   d1
.next_option:
        move.b  (a2)+,d2
        cmpi.b  #$ff,d2
        beq.b   .use_last_option
        cmp.b   d2,d0
        beq.b   .publish_index
        addq.w  #1,d1
        bra.b   .next_option
.publish_index:
        move.w  d1,$40(a0)
        rts
.use_last_option:
        ; Use the last index if no listed value matches.
        move.w  $42(a0),d1
        subq.w  #1,d1
        move.w  d1,$40(a0)
        rts

find_record_option_index_com23_8524_end:
        ifne    find_record_option_index_com23_8524_end-$00ff8554
        fail    "find_record_option_index_com23_8524 size changed"
        endif
