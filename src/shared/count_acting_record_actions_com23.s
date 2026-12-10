; Publish acting-record action counts for COM_23.
; COM_23.P [0x9310,0x9342); 50 bytes in 2 game images.
; Index acting-record data at +$5E with the scene-state index. Publish
; that byte, a second count of four, and their sum. Matched action
; routines use the same acting record and count fields.

        org     $00ff9310

acting_record                  equ     $00ffc3ba
scene_state_index              equ     $00ffc622
primary_action_count           equ     $00ffc3dc
extra_action_count             equ     $00ffc3de
action_value_count             equ     $00ffc3da

count_acting_record_actions_com23:
        ; Read and publish the acting-record counts.
        movea.l   acting_record.l,a1
        adda.l    #$5e,a1
        move.w    scene_state_index.l,d1
        clr.w     d0
        move.b    (a1,d1.w),d0
        move.w    #$4,d1
        move.w    d0,primary_action_count.l
        move.w    d1,extra_action_count.l
        add.w     d1,d0
        move.w    d0,action_value_count.l
        rts

count_acting_record_actions_com23_end:
        ifne    count_acting_record_actions_com23_end-count_acting_record_actions_com23-$32
        fail    "count_acting_record_actions_com23 size changed"
        endif
