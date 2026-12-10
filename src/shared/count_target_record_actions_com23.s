; Publish target-record action counts for COM_23.
; COM_23.P [0x9342,0x9376); 52 bytes in 2 game images.
; Select target-record byte +$40 or +$45 from the action mode. Publish
; the value and a zero second count, then publish their sum. Matched
; action routines use the same target record and count fields.

        org     $00ff9342

target_record                  equ     $00ffc3c0
action_mode                    equ     $00ffc624
primary_action_count           equ     $00ffc3dc
extra_action_count             equ     $00ffc3de
action_value_count             equ     $00ffc3da

count_target_record_actions_com23:
        ; Select the target-record value.
        clr.w     d0
        movea.l   target_record.l,a2
        tst.w     action_mode.l
        beq.b     count_target_record_actions_com23_use_alternate_value
        move.b    $40(a2),d0
        bra.b     count_target_record_actions_com23_publish_counts
count_target_record_actions_com23_use_alternate_value:
        move.b    $45(a2),d0
count_target_record_actions_com23_publish_counts:
        ; Publish both counts and their sum.
        move.w    #$0,d1
        move.w    d0,primary_action_count.l
        move.w    d1,extra_action_count.l
        add.w     d1,d0
        move.w    d0,action_value_count.l
        rts

count_target_record_actions_com23_end:
        ifne    count_target_record_actions_com23_end-count_target_record_actions_com23-$34
        fail    "count_target_record_actions_com23 size changed"
        endif
