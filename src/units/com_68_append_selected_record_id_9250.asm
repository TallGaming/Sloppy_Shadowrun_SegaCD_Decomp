; Shadowrun Sega CD -- com 68 append selected record id 9250.
;
; COM_68.P [0x9250,0x926A), 26 bytes; mapped direct
; callers at +0x8A82, +0x924A, +0xA520. Matched record, option or scene data provides
; game-code provenance. Data bounds and runtime behavior remain unproven.

        org     $00ff9250

record_id_count               equ     $00ffcfd4
record_id_list                equ     $00ffbff6

com_68_append_selected_record_id_9250:
        ; Append the selected record's ID byte to the record list.
        move.w  record_id_count.l,d0
        lea.l   record_id_list.l,a2
        move.b  $1(a0),(a2,d0.w)
        addq.w  #1,record_id_count.l
        rts

com_68_append_selected_record_id_9250_end:
        ifne    com_68_append_selected_record_id_9250_end-$00ff926a
        fail    "com_68_append_selected_record_id_9250 size changed"
        endif
