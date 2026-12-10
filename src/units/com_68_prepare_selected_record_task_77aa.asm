; Shadowrun Sega CD -- com 68 prepare selected record task 77aa.
;
; Reference COM_68.P [0x77AA,0x77D2), 40 bytes in
; 1 game occurrence(s). Every occurrence has a mapped direct caller.
; Selected-record, action, option or grid state establishes game provenance.
; Referenced helpers and data remain separate. Bounds and runtime are unproven.

        org     $00ff77aa

selected_record                equ     $0021abd4
record_task_value              equ     $00ffced8

com_68_prepare_selected_record_task_77aa:
        ; Prepare task fields and use the selected record's flag.
        move.w  $4a(a0),record_task_value.l
        move.w  #$30,$28(a0)
        move.w  #4,$2a(a0)
        movea.l selected_record.l,a2
        tst.b   $4e(a2)
        bne.b   .finish
        move.w  #3,$2a(a0)
.finish:
        rts

com_68_prepare_selected_record_task_77aa_end:
        ifne    com_68_prepare_selected_record_task_77aa_end-$00ff77d2
        fail    "com_68_prepare_selected_record_task_77aa size changed"
        endif
