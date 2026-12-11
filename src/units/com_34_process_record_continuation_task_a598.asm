; Advance the selected record through its two continuation states.
; COM_34.P code ranges [0xA598,0xA60C) and [0xA674,0xA68E).
; The matched handoff registers this callback and supplies both records.
; The separate code in the gap is reserved and is never patched.

        org     $00ffa598

selected_record         equ $0021abda
continuation_record     equ $0021abd4
wait_task_tick          equ $00ff3cea
end_record_task         equ $00ff3ca8
prepare_record          equ $00ff5784
update_record           equ $00ff57dc
prepare_record_state    equ $00ff5c48
start_record_state      equ $00ff5c5c
configure_record_state  equ $00ff5a88
advance_record_state    equ $00ff5b60

com_34_process_record_continuation_task_a598:
        movea.l selected_record.l,a2
        bsr.w   prepare_record
        movea.l selected_record.l,a1
        bsr.w   update_record
        bsr.w   prepare_record_state
        bsr.w   start_record_state
        movea.l selected_record.l,a1
        move.b  #4,$7c(a1)
.wait_first_state:
        bsr.w   wait_task_tick
        movea.l selected_record.l,a1
        tst.b   $7c(a1)
        beq.b   .next_state
        rts
.next_state:
        clr.w   $21ac02.l
        move.w  #$a,$21ac00.l
        bsr.w   configure_record_state
        bsr.w   wait_task_tick
        bsr.w   advance_record_state
        movea.l selected_record.l,a1
        move.b  #6,$7c(a1)
.wait_second_state:
        bsr.w   wait_task_tick
        movea.l selected_record.l,a1
        move.b  $7c(a1),d0
        beq.w   com_34_process_record_continuation_finish_a674
        rts

        ds.b    104             ; Reserve the separate code between ranges.

; The mapped continuation is also an independent entry.
com_34_process_record_continuation_finish_a674:
        movea.l continuation_record.l,a1
        move.l  $30(a0),$2(a1)
        bsr.w   wait_task_tick
        clr.b   $ffc414.l
        bra.w   end_record_task
