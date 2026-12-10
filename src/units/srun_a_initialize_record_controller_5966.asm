; Initialize a record controller and install the input callback at +$5A54. A
; verified table dispatcher reaches the first entry; a record callback edge
; reaches the second. The callback calls the matched input-state sampler,
; updates selection fields and returns or transfers to the existing
; continuation. Two six-byte intervals are reserved and never patched.
;
; SRUN_A.P file+$5966; 466 code bytes.
; Each labeled entry and branch target follows the strict code map.
; External helpers and all non-code bytes remain outside this unit.

        org     $00ff5966

existing_helper_314e           equ     $00ff314e
existing_helper_320e           equ     $00ff320e
existing_helper_3238           equ     $00ff3238
existing_wait_for_timer_or_save_continuation_3250 equ     $00ff3250
existing_helper_326a           equ     $00ff326a
existing_helper_3536           equ     $00ff3536
existing_srun_a_input_state_sampler_5b44_5b44 equ     $00ff5b44
existing_srun_a_object_resource_queue_5c26_5c26 equ     $00ff5c26
existing_srun_a_pair_numeric_field_setup_5c48_5c48 equ     $00ff5c48
existing_srun_a_decimal_glyph_field_transfer_5c7c_5c7c equ     $00ff5c7c


; Entry.
initialize_record_controller:
        lea.l     initialize_record_controller_input_callback.l,a1
        bsr.w     existing_helper_314e
        bcc.b     initialize_record_controller_initialize_record
        rts

; Initialize record.
initialize_record_controller_initialize_record:
        movea.l   a1,a0
        move.b    #$ff,$ffc415.l
        move.b    #$ff,$ffc414.l
        clr.w     $ffcde0.l
        move.w    #$160,$a(a0)
        move.w    #$160,$e(a0)
        move.w    #$fffc,$16(a0)
        move.b    #$1,$6(a0)
        move.w    #$200,$8(a0)
        clr.w     $ffcdda.l
        move.w    #$32,$ffcddc.l
        move.w    #$2,$ffcdde.l
        move.w    #$a480,d0
        move.l    $ffbd28.l,d2
        move.w    #$6,d4
        bsr.w     existing_srun_a_decimal_glyph_field_transfer_5c7c_5c7c
        bsr.w     existing_wait_for_timer_or_save_continuation_3250
        move.l    #$42000,$ffc36e.l
        move.l    #$ac000,$ffc372.l
        move.w    #$52bf,$ffc376.l
        bset.b    #$3,$ffc352.l
        bsr.w     existing_wait_for_timer_or_save_continuation_3250
        movea.l   #$22d980,a1
        move.w    #$f000,d0
        move.w    #$400,d1
        bsr.w     existing_helper_3536
        movea.l   #$231880,a1
        move.w    #$f800,d0
        move.w    #$380,d1
        bsr.w     existing_helper_3536
        bsr.w     existing_wait_for_timer_or_save_continuation_3250
        move.w    #$0,$26(a0)
        move.w    #$3,$28(a0)
        move.w    $ffcdde.l,$2a(a0)
        bsr.w     existing_srun_a_object_resource_queue_5c26_5c26
        ori.b     #$80,$6(a0)
        move.w    #$1c,d0
        bsr.w     existing_helper_3238
        bsr.w     existing_helper_326a
        bsr.w     existing_wait_for_timer_or_save_continuation_3250

; Input callback.
initialize_record_controller_input_callback:
        bsr.w     existing_srun_a_input_state_sampler_5b44_5b44
        bcs.b     initialize_record_controller_check_selection
        rts

; Check selection.
initialize_record_controller_check_selection:
        cmpi.w    #$a,$26(a0)
        bcc.w     initialize_record_controller_check_special_selection
        move.w    $26(a0),d0
        bne.b     initialize_record_controller_check_countdown
        tst.w     $ffcdda.l
        bne.b     initialize_record_controller_check_countdown
        rts

; Check countdown.
initialize_record_controller_check_countdown:
        tst.w     $2a(a0)
        bne.b     initialize_record_controller_update_selection_index
        rts

; Update selection index.
initialize_record_controller_update_selection_index:
        move.w    $ffcdda.l,d1
        mulu.w    #$a,d1
        add.w     d0,d1
        andi.l    #$ffff,d1
        move.l    $ffbd28.l,d2
        sub.l     d1,d2
        bpl.b     initialize_record_controller_store_selection_index
        move.w    #$1,$ffcde0.l
        bra.w     initialize_record_controller_finish_controller

        ds.b    6              ; Reserve the gap; its separate code is preserved.


; Store selection index.
initialize_record_controller_store_selection_index:
        move.w    d1,$ffcdda.l
        subq.w    #$1,$2a(a0)
        bsr.w     existing_srun_a_pair_numeric_field_setup_5c48_5c48
        rts

; Check special selection.
initialize_record_controller_check_special_selection:
        cmpi.w    #$c,$26(a0)
        beq.b     initialize_record_controller_reset_selection_index
        cmpi.w    #$d,$26(a0)
        beq.b     initialize_record_controller_choose_result
        rts

; Reset selection index.
initialize_record_controller_reset_selection_index:
        clr.w     $ffcdda.l
        move.w    $ffcdde.l,$2a(a0)
        bsr.w     existing_srun_a_pair_numeric_field_setup_5c48_5c48
        rts

; Choose result.
initialize_record_controller_choose_result:
        move.w    #$2,d0
        tst.w     $ffcdda.l
        beq.b     initialize_record_controller_store_result
        move.w    $ffcddc.l,d0
        cmp.w     $ffcdda.l,d0
        bcc.b     initialize_record_controller_adjust_state_value
        move.w    #$3,d0

; Store result.
initialize_record_controller_store_result:
        move.w    d0,$ffcde0.l
        bra.w     initialize_record_controller_finish_controller

        ds.b    6              ; Reserve the gap; its separate code is preserved.


; Adjust state value.
initialize_record_controller_adjust_state_value:
        clr.l     d0
        move.w    $ffcdda.l,d0
        move.l    $ffbd28.l,d1
        sub.l     d0,d1
        move.l    d1,$ffbd28.l

; Finish controller.
initialize_record_controller_finish_controller:
        neg.w     $16(a0)
        move.w    #$1c,d0
        bsr.w     existing_helper_3238
        bsr.w     existing_helper_326a
        bsr.w     existing_wait_for_timer_or_save_continuation_3250
        clr.b     $ffc414.l
        bra.w     existing_helper_320e
