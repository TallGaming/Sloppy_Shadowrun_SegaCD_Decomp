; Prepare the selected-record choice count.
; COM_10.P [0x7574,0x759C); 40 bytes in 31 game images.
; Copy the saved selection, set the task mode, and select three or four
; choices from selected-record byte +$4E. Record bounds are unproven.

        org     $00ff7574

selected_option                equ     $00ffced4
selected_record                equ     $0021abd4

prepare_record_selection_count:
        ; Restore the saved choice and initialize the task.
        move.w    $4a(a0),selected_option.l
        move.w    #$30,$28(a0)
        move.w    #$4,$2a(a0)
        ; Use three choices when the selected field is zero.
        movea.l   selected_record.l,a2
        tst.b     $4e(a2)
        bne.b     prepare_record_selection_count_done
        move.w    #$3,$2a(a0)
prepare_record_selection_count_done:
        rts

prepare_record_selection_count_end:
        ifne    prepare_record_selection_count_end-prepare_record_selection_count-$28
        fail    "prepare_record_selection_count size changed"
        endif
