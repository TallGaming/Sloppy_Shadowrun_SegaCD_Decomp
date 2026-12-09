; Prepare action counts from the current record in A1.
; COM_42.P [0x9E48,0x9E6A); 34 bytes in six overlays.
; The mapped action tasks pass A1 and consume the two fields and sum.
; Record bounds remain unproven.

        org     $00ff9e48

first_action_count             equ     $00ffc4dc
second_action_count            equ     $00ffc4de
total_action_count             equ     $00ffc4da

prepare_current_record_action_counts:
        ; Read and zero-extend record bytes +$4A and +$6E.
        clr.w     d0
        move.b    $4a(a1),d0
        clr.w     d1
        move.b    $6e(a1),d1
        ; Publish both counts and their sum.
        move.w    d0,first_action_count.l
        move.w    d1,second_action_count.l
        add.w     d1,d0
        move.w    d0,total_action_count.l
        rts

prepare_current_record_action_counts_end:
        ifne    prepare_current_record_action_counts_end-prepare_current_record_action_counts-$22
        fail    "prepare_current_record_action_counts size changed"
        endif
