; Prepare a target-record action task for COM_42.
; COM_42.P [0xAB1E,0xAB48); 42 bytes in 3 game images.
; Read the target-record pointer and call the existing action helpers.
; Set task-record fields from the result. Matched action displays use
; the same target-record pointer. Helper and task bounds remain unproven.

        org     $00ffab1e

target_record                  equ     $00ffc4c0
read_target_record_value       equ     $00ff3960
continue_action_task           equ     $00ff38fc

prepare_target_action_task_com42_ab1e:
        ; Read the target-record action value.
        movea.l   target_record.l,a1
        bsr.w     read_target_record_value
        lsr.w     #$1,d0
        move.b    d0,$30(a0)
        clr.b     d1
        move.b    $32(a0),d1
        mulu.w    d1,d0
        add.b     $33(a0),d0
        move.b    d0,$31(a0)
        move.b    d0,$9(a0)
        bsr.w     continue_action_task
        rts

prepare_target_action_task_com42_ab1e_end:
        ifne    prepare_target_action_task_com42_ab1e_end-prepare_target_action_task_com42_ab1e-$2a
        fail    "prepare_target_action_task_com42_ab1e size changed"
        endif
