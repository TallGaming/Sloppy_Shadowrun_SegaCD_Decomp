; Prepare simple action counts from the target record.
; COM_42.P [0x9E6A,0x9E90); 38 bytes in six overlays.
; Publish target byte +$40, zero, and their sum for the action path.
; Record bounds remain unproven.

        org     $00ff9e6a

target_action_record           equ     $00ffc4c0
first_action_count             equ     $00ffc4dc
second_action_count            equ     $00ffc4de
total_action_count             equ     $00ffc4da

prepare_target_simple_counts:
        ; Read the target field and initialize the second count.
        movea.l   target_action_record.l,a1
        clr.w     d0
        move.b    $40(a1),d0
        move.w    #$0,d1
        ; Publish both counts and their sum.
        move.w    d0,first_action_count.l
        move.w    d1,second_action_count.l
        add.w     d1,d0
        move.w    d0,total_action_count.l
        rts

prepare_target_simple_counts_end:
        ifne    prepare_target_simple_counts_end-prepare_target_simple_counts-$26
        fail    "prepare_target_simple_counts size changed"
        endif
