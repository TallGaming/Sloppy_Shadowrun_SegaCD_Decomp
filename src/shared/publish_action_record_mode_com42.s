; Publish the selected action-record mode.
; COM_42.P [0x71AE,0x71D0); 34 bytes in 6 game images.
; Use the target record at $FFC4C0, publish mode six, then combine
; record bytes +$73 and +$74 with mode $9600. The matched action
; display path uses the same target record.

        org     $00ff71ae

target_record                  equ     $00ffc4c0
publish_action_mode            equ     $00ff3c7c

publish_action_record_mode_com42:
        ; Publish the target record action mode.
        movea.l   target_record.l,a1
        move.w    #$6,d0
        bsr.w     publish_action_mode
        move.w    #$9600,d0
        move.b    $73(a1),d1
        move.b    $74(a1),d0
        lsl.b     #$4,d1
        or.b      d1,d0
        bra.w     publish_action_mode

publish_action_record_mode_com42_end:
        ifne    publish_action_record_mode_com42_end-publish_action_record_mode_com42-$22
        fail    "publish_action_record_mode_com42 size changed"
        endif
