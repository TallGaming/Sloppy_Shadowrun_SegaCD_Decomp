; Run the COM_68 selected-record value sequence.
; COM_68.P [0x5B62,0x5BEA), called by mapped action paths. The matched
; COM_10 value sequence uses the same saved task and selected-record
; fields. Save the BSR continuation and A1, run the existing value and
; wait helpers, and select paths using $FFBD30, $21AC17 and record +$40.
; A nonzero task byte +$2C returns early. The final direct branch enters
; an existing dispatcher; all helpers and record bounds remain separate.

        org     $00ff5b62

value_sequence_flag     equ     $00ffbd30
selected_value_mode     equ     $0021ac17
existing_step_5f60      equ     $00ff5f60
existing_step_5f74      equ     $00ff5f74
existing_wait_3f1e      equ     $00ff3f1e
existing_step_5bf4      equ     $00ff5bf4
existing_step_5c26      equ     $00ff5c26
existing_step_6012      equ     $00ff6012
existing_step_604e      equ     $00ff604e
existing_step_578a      equ     $00ff578a
existing_step_59fe      equ     $00ff59fe
existing_step_619a      equ     $00ff619a
existing_step_61b8      equ     $00ff61b8
existing_return_5bea    equ     $00ff5bea
existing_dispatch_5ea2  equ     $00ff5ea2

com_68_run_record_value_sequence_5b62:
        movem.l (a7)+,d0
        move.l  d0,$38(a0)
        move.l  a1,$3c(a0)
        bsr.w   existing_step_5f60
        bsr.w   existing_step_5f74
        bsr.w   existing_wait_3f1e
        movea.l $3c(a0),a1
        bsr.w   existing_step_5bf4
        bsr.w   existing_step_5c26
        tst.w   value_sequence_flag.l
        bne.b   .alternate_value
        tst.b   selected_value_mode.l
        bne.b   .second_first_step
        bsr.w   existing_step_6012
        bra.b   .wait_first_step

.second_first_step:
        bsr.w   existing_step_604e

.wait_first_step:
        bsr.w   existing_wait_3f1e
        movea.l $3c(a0),a1
        cmpi.b  #4,$40(a1)
        bcc.b   .alternate_value
        bsr.w   existing_step_578a
        bsr.w   existing_wait_3f1e
        tst.b   $2c(a0)
        beq.b   .wait_second_step
        rts

.alternate_value:
        bsr.w   existing_step_59fe

.wait_second_step:
        bsr.w   existing_wait_3f1e
        tst.w   value_sequence_flag.l
        bne.b   existing_return_5bea
        tst.b   selected_value_mode.l
        bne.b   .second_result_step
        bsr.w   existing_step_619a
        bra.b   .finish_result

.second_result_step:
        bsr.w   existing_step_61b8

.finish_result:
        bsr.w   existing_wait_3f1e
        bra.w   existing_dispatch_5ea2

com_68_run_record_value_sequence_5b62_end:
        ifne    com_68_run_record_value_sequence_5b62_end-com_68_run_record_value_sequence_5b62-$88
        fail    "COM_68 record value sequence size changed"
        endif
