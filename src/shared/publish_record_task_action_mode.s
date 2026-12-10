; Publish the record task action mode.
; COM_10.P [0x294C,0x295E); 18 bytes in 31 game images.
; Combine task words +$40 and +$44 with mode bits $9100, then branch
; to the existing mode publisher. Matched record-choice action wrappers
; tail-branch to this routine.

        org     $00ff294c

publish_selection_mode         equ     $00ff2f94

publish_record_task_action_mode:
        ; Build the record task action mode.
        move.w    $40(a0),d0
        lsl.w     #$4,d0
        or.w      $44(a0),d0
        ori.w     #$9100,d0
        bra.w     publish_selection_mode

publish_record_task_action_mode_end:
        ifne    publish_record_task_action_mode_end-publish_record_task_action_mode-$12
        fail    "publish_record_task_action_mode size changed"
        endif
