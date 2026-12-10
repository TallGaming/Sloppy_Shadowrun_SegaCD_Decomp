; Set up a record slot and its indexed resource in SRUN_X. This variant
; follows the matched game record-slot setup, uses the same resource table and
; slot buffer, and calls the maintained resource-field helpers.
;
; SRUN_X.P file+$2d80; 114 code bytes.
; Mapped callers, canonical copies and all control-flow targets were checked.
; External helper bodies and data are outside this source.

        org     $00ff2d80

existing_helper_2396           equ     $00ff2396
existing_derive_resource_field_deltas_2e6c equ     $00ff2e6c
existing_expand_resource_field_pairs_2e90 equ     $00ff2e90
existing_store_record_slot_resource_pointer_2f6a equ     $00ff2f6a


; Entry.
setup_record_slot_resource_srun_x:
        lea.l     $ff2df2.l,a1
        bsr.w     existing_helper_2396
        bcc.w     setup_record_slot_resource_srun_x_initialize_slot
        rts

; Initialize slot.
setup_record_slot_resource_srun_x_initialize_slot:
        move.w    #$8,$2a(a1)
        bsr.w     existing_store_record_slot_resource_pointer_2f6a
        andi.w    #$3,d0
        move.w    d0,$8(a1)
        move.b    d1,$29(a1)
        mulu.w    #$82,d0
        lea.l     $23e4f8.l,a3
        adda.l    d0,a3
        move.l    a3,$e(a1)
        addq.w    #$1,(a3)
        move.w    (a3),$12(a1)
        movem.l   a2,-(a7)
        clr.l     d0
        move.w    $8(a1),d0
        lsl.l     #$5,d0
        lea.l     $ffc8b0.l,a2
        adda.l    d0,a2
        adda.l    #$2,a3
        bsr.w     existing_expand_resource_field_pairs_2e90
        movem.l   (a7)+,a2
        movea.l   $e(a1),a3
        adda.l    #$32,a3
        bsr.w     existing_expand_resource_field_pairs_2e90
        bsr.w     existing_derive_resource_field_deltas_2e6c
        rts
