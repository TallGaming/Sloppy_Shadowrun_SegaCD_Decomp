; Shadowrun Sega CD -- queue target record action fields com23 6d50.
;
; Reference COM_23.P [0x6D50,0x6D72), 34 bytes in
; 2 game occurrence(s). Every occurrence has a mapped direct caller.
; Selected-record, action, option or grid state establishes game provenance.
; Referenced helpers and data remain separate. Bounds and runtime are unproven.

        org     $00ff6d50

target_record                  equ     $00ffc3c0
queue_action_display_code      equ     $00ff36da

queue_target_record_action_fields_com23_6d50:
        ; Queue the target record's packed action fields.
        movea.l target_record.l,a1
        move.w  #6,d0
        bsr.w   queue_action_display_code
        move.w  #$9600,d0
        move.b  $73(a1),d1
        move.b  $74(a1),d0
        lsl.b   #4,d1
        or.b    d1,d0
        bra.w   queue_action_display_code

queue_target_record_action_fields_com23_6d50_end:
        ifne    queue_target_record_action_fields_com23_6d50_end-$00ff6d72
        fail    "queue_target_record_action_fields_com23_6d50 size changed"
        endif
