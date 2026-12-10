; Compute a selected record value and update its accumulated word.
; The mode byte selects either a record-field calculation or a short path.
; The called record-value helpers remain separate.

        org     $00ffabaa

selected_record         equ $0021abde
other_record            equ $0021abda
record_mode             equ $0021ab59
record_field_selector   equ $0021ab54
record_accumulator      equ $0021abf0
existing_helper_a73e    equ $00ffa73e
existing_lookup_value   equ $00ffa6f8
existing_helper_a6e4    equ $00ffa6e4

compute_selected_record_metric:
        movea.l selected_record.l,a2
        clr.w   d0
        move.b  record_mode.l,d0
        bne.b   compute_selected_record_metric_short
        clr.w   d0
        tst.b   record_field_selector.l
        beq.b   compute_selected_record_metric_field_4d
        move.b  $48(a2),d0
        bra.b   compute_selected_record_metric_accumulate

compute_selected_record_metric_field_4d:
        move.b  $4d(a2),d0

compute_selected_record_metric_accumulate:
        move.w  d0,record_accumulator.l
        movea.l other_record.l,a1
        bsr.w   existing_helper_a73e
        add.w   d1,record_accumulator.l
        bsr.w   existing_lookup_value
        lsr.w   #1,d1
        add.w   d1,record_accumulator.l
        bsr.w   existing_helper_a6e4
        add.w   d1,d0
        rts

compute_selected_record_metric_short:
        sub.b   $66(a2),d0
        move.w  d0,record_accumulator.l
        bsr.w   existing_helper_a73e
        add.w   d1,record_accumulator.l
        rts
