; Shadowrun (Sega CD, Compile, 1996) -- SRUN_A.P overlay initializer
;
; Canonical identity: SRUN_A.P [0x0420, 0x04BE), LBA 3682
; Runtime range:      $00FF0420-$00FF04BE (overlay load base $00FF0000)
; Entry evidence:      the accepted controller pilot calls $00FF0420 at 0x50.
;
; This routine establishes observed overlay state, copies eight longwords from
; fixed main-CPU address $00210000 to the overlay workspace, and returns. Names identify the
; accessed storage structurally; their gameplay meanings are unverified.
; Explicit absolute-long operands and BSR widths retain the original encodings.

        org     $00ff0420

selection_index          equ     $00ffbd22
selected_id_word         equ     $00ffc354
selected_id_aux_word     equ     $00ffc356
overlay_pointer_value    equ     $00ffc358
initializer_pointer_value equ    $00ffc3a2
overlay_flags            equ     $00ffc352
controller_sentinel      equ     $00ffc422
controller_state         equ     $00ffc448
saved_controller_state   equ     $00ffc3ac
copy_destination         equ     $00ffce82
copy_source              equ     $00210000
overlay_flag_a           equ     $00ffc416
overlay_flag_b           equ     $00ffc414
overlay_mode_word        equ     $00ffcfaa
overlay_clear_long       equ     $00ffcdb4

external_id_table        equ     $00ff0410
routine_ff04be           equ     $00ff04be
routine_ff053a           equ     $00ff053a
routine_ff0308           equ     $00ff0308
routine_ff42c4           equ     $00ff42c4
routine_ff4312           equ     $00ff4312
routine_ff03de           equ     $00ff03de

overlay_initializer:
        move.l  #$0003c800,(initializer_pointer_value).l
        bsr.w   routine_ff04be
        move.w  (selection_index).l,d0
        lsl.w   #1,d0
        move.w  (external_id_table,pc,d0.w),(selected_id_word).l
        move.w  #$0000,(selected_id_aux_word).l
        move.l  #$00090000,(overlay_pointer_value).l
        bset.b  #0,(overlay_flags).l
        move.w  #$ffff,(controller_sentinel).l
        bsr.w   routine_ff053a
        jsr     routine_ff42c4(pc)
        jsr     routine_ff0308(pc)
        move.w  (controller_state).l,(saved_controller_state).l
        move.w  #$9800,d0
        move.w  #$1000,d1
        movea.l #$00000000,a1
        bsr.w   routine_ff4312
        bsr.w   routine_ff03de

        ; Copy exactly eight 32-bit words from the fixed source address into overlay RAM.
        lea     (copy_source).l,a1
        lea     (copy_destination).l,a2
        move.w  #$0007,d0
.copy_loop:
        move.l  (a1)+,(a2)+
        dbra    d0,.copy_loop

        clr.b   (overlay_flag_a).l
        clr.b   (overlay_flag_b).l
        move.w  #$ff00,(overlay_mode_word).l
        clr.l   (overlay_clear_long).l
        rts

overlay_initializer_end:
        ifne    overlay_initializer_end-$00ff04be
        fail    "SRUN_A initializer size/layout changed"
        endif
