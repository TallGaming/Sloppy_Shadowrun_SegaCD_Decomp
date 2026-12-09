; Shadowrun Sega CD -- execute the action for the selected grid record
;
; COM_10.P [0x57DC,0x585E); 130 bytes in 31 COM overlays.
; Input: A0 points to a task record; A1 points to the selected record. The
; BSR return PC is consumed and saved at A0+$38; A1 is saved at A0+$3C.
; The task may return early while record byte A1+$7C is nonzero. Otherwise,
; it publishes the saved continuation at A0+$02 and jumps through A0+$38.
; $21ABE4 is the selected-record index written by select_grid_record. When
; nonzero, the routine calls the unresolved function pointer at offset $20
; in the table pointed to by $FFCEA2. Its contract and side effects remain
; unknown. It later resolves the index and writes a pointer to $21ABDE.
; D0, A1, A2, A6 and condition codes change; helper register preservation is
; not established. No VDP register is accessed directly here.
; Relative helper targets: entry+$3EC, +$422, -$1AF2, -$C94, -$A3C,
; -$C12, +$CCC and +$4D0. These helpers remain separate.
;
        org     $00ff57dc

selected_record_index   equ     $0021abe4
selected_record_pointer equ     $0021abde
action_dispatch_table   equ     $00ffcea2

run_selected_record_action:
        movem.l (a7)+,d0
        move.l  d0,$38(a0)
        move.l  a1,$3c(a0)
        bsr.w   run_selected_record_action+$3ec
        bsr.w   run_selected_record_action+$422
        bsr.w   run_selected_record_action-$1af2
        movea.l $3c(a0),a1
        bsr.w   run_selected_record_action-$c94
        bsr.w   run_selected_record_action-$a3c
        bsr.w   run_selected_record_action-$1af2
        movea.l $3c(a0),a1
        move.b  #3,$7c(a1)
        bsr.w   run_selected_record_action-$1af2
        movea.l $3c(a0),a1
        tst.b   $7c(a1)
        beq.b   .record_ready
        rts

.record_ready:
        tst.w   selected_record_index.l
        beq.b   .after_action
        ; The table entry and its indirect callee are not yet resolved.
        move.w  #$0020,d0
        movea.l action_dispatch_table.l,a6
        movea.l 0(a6,d0.w),a6
        jsr     (a6)
.after_action:
        bsr.w   run_selected_record_action-$c12
        bsr.w   run_selected_record_action-$1af2
        move.w  selected_record_index.l,d0
        beq.b   .resume
        bsr.w   run_selected_record_action+$ccc
        move.l  d0,selected_record_pointer.l
        bsr.w   run_selected_record_action+$4d0
.resume:
        movea.l $38(a0),a2
        move.l  a2,$02(a0)
        jmp     (a2)

run_selected_record_action_end:
        ifne    run_selected_record_action_end-run_selected_record_action-$82
        fail    "selected record action size changed"
        endif
