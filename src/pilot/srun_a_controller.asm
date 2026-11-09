; Shadowrun (Sega CD, Compile, 1996) - SRUN_A.P controller pilot
;
; File slice:    SRUN_A.P [0x002A,0x0308)
; Runtime range: $00FF002A-$00FF0308 (loaded at $00FF0000)
; Entry:         execution reaches controller_entry from the overlay startup.
; Exit:          this unit loops through controller_dispatch or tail-branches to
;                external overlay routines. The generic helper at $00FF0308 is
;                called but deliberately excluded from the authored pilot.
;
; Names describe observed instruction behavior. "Controller", "state", and
; "selection" are structural inferences from the dispatch and lookup pattern;
; no specific gameplay meaning is claimed. Absolute .L, branch widths, and the
; explicit zero index displacements preserve the original encodings.

        org     $00ff002a

; Mutable overlay globals used by this controller.
controller_state        equ     $00ffc448
controller_substate_byte equ   $00ffcffa
substate_selector_word equ     $00ffcffa
pending_transition      equ     $00ffcfd8
selection_index         equ     $00ffbd22
selection_item_index    equ     $00ffbd08
selection_workspace     equ     $00ffbd34
saved_context           equ     $00ffbd04
active_context          equ     $00ffc40c
controller_flag_word    equ     $00ffceae
controller_aux_word     equ     $00ffc44a
controller_status_word  equ     $00ffc04c
controller_flag_byte    equ     $00ffc3e0
controller_value_word   equ     $00ffc3d4
external_flag_byte      equ     $00ffce6a

; Hardware/register behavior is not inferred beyond the literal write.
main_register_a1200e    equ     $00a1200e

; Calls outside the authored range. Address-qualified names are intentional:
; their semantics have not yet been established by runtime tracing.
routine_ff032c          equ     $00ff032c
generic_helper_ff0308   equ     $00ff0308
routine_ff034a          equ     $00ff034a
routine_ff0420          equ     $00ff0420
routine_ff053a          equ     $00ff053a
routine_ff1910          equ     $00ff1910
routine_ff193e          equ     $00ff193e
routine_ff1e80          equ     $00ff1e80
routine_ff30a6          equ     $00ff30a6
routine_ff30e4          equ     $00ff30e4
routine_ff4062          equ     $00ff4062
routine_ff42c4          equ     $00ff42c4
routine_ff4acc          equ     $00ff4acc
routine_ff4d6e          equ     $00ff4d6e
routine_ff4d90          equ     $00ff4d90
external_id_table       equ     $00ff0410

; Calls/tail-branches to routine_ff4062 consistently provide an ID/value in
; D0 and a small mode in D1. Calls to ff1e80/ff1910 consume the table-selected
; D0 value. Those interfaces are observed; their higher-level purpose is not.

controller_entry:
        clr.b   (main_register_a1200e).l
        bsr.w   routine_ff032c
        move.w  #$ffff,($00ffc300).l
        bsr.w   routine_ff42c4
; Original controller re-entry point at file offset 0x40.
controller_entry_after_init:
        tst.w   (controller_flag_word).l
        bne.b   .flag_already_set
        bsr.w   routine_ff034a
        bra.w   controller_dispatch
.flag_already_set:
        bsr.w   routine_ff0420

controller_dispatch:
        move.w  #$ffff,($00ffc422).l
        jsr     routine_ff053a(pc)
        jsr     routine_ff42c4(pc)
        jsr     generic_helper_ff0308(pc)

        ; Primary word states are checked before byte substates. Unrecognized
        ; combinations execute three external update calls and loop.
        cmpi.w  #$0002,(controller_state).l
        beq.w   state_two_lookup
        cmpi.w  #$0003,(controller_state).l
        beq.w   state_three
        cmpi.w  #$0000,(controller_state).l
        beq.w   reset_controller
        cmpi.w  #$ffff,(controller_state).l
        beq.w   reset_controller
        cmpi.w  #$fffe,(controller_state).l
        beq.w   state_minus_two
        cmpi.b  #$01,(controller_substate_byte).l
        beq.w   substate_one
        cmpi.b  #$ff,(controller_substate_byte).l
        beq.w   substate_ff
        cmpi.w  #$fffe,(pending_transition).l
        beq.w   pending_minus_two
        jsr     routine_ff193e(pc)
        jsr     routine_ff30e4(pc)
        jsr     routine_ff4acc(pc)
        bra.w   controller_dispatch

state_minus_two:
        bsr.w   routine_ff30a6
        bsr.w   routine_ff4d6e
        cmpi.b  #$ff,(external_flag_byte).l
        beq.b   reset_state_words
        clr.w   (controller_flag_word).l
        move.w  #$0001,(controller_state).l

        ; Advance selection_index, but preserve D0 across the local workspace
        ; clear so the incremented word can be committed afterward.
        move.w  (selection_index).l,d0
        addq.w  #1,d0
        movem.l d0,-(a7)
        bsr.w   clear_selection_workspace
        movem.l (a7)+,d0
        move.w  d0,(selection_index).l
        move.w  #$00ff,(controller_status_word).l
        bsr.w   routine_ff4d90
        bsr.w   routine_ff053a
        bsr.w   routine_ff053a
        bsr.w   routine_ff053a
        cmpi.w  #$0008,(selection_index).l
        bcs.w   dispatch_next_selection

reset_state_words:
        clr.w   (controller_state).l
        bra.w   reset_controller

dispatch_next_selection:
        move.w  (controller_value_word).l,d0
        move.w  (selection_index).l,d1
        addq.w  #1,d1
        andi.w  #$0007,d1
        bsr.w   routine_ff4062
        bra.w   controller_entry_after_init

state_two_lookup:
        bsr.w   routine_ff4d90
        clr.w   (controller_aux_word).l
        andi.b  #$ef,(controller_flag_byte).l
        move.w  (selection_index).l,d1
        lsl.w   #2,d1
        lea     (selection_pointer_table).l,a2
        movea.l (a2,d1.w),a3
        move.w  (selection_item_index).l,d1
        lsl.w   #1,d1
        move.w  (a3,d1.w),d0
        move.w  #$0008,d1
        bra.w   routine_ff4062

; Seven relocated pointers select seven variable-length word-ID lists. Their
; values are confirmed data; the meaning of each ID remains unknown.
selection_pointer_table:
        dc.l    selection_ids_0
        dc.l    selection_ids_1
        dc.l    selection_ids_2
        dc.l    selection_ids_3
        dc.l    selection_ids_4
        dc.l    selection_ids_5
        dc.l    selection_ids_6

selection_ids_0:
        dc.w    $0132,$0133,$0134,$0135,$0136
selection_ids_1:
        dc.w    $0137,$0138,$0139,$013a,$013b
selection_ids_2:
        dc.w    $013c,$013d,$013e,$013f,$0140,$0141
selection_ids_3:
        dc.w    $0142,$0143,$0144,$0145,$0146
selection_ids_4:
        dc.w    $0147,$0148,$0149,$014a,$014b
selection_ids_5:
        dc.w    $014c,$014d,$014e,$014f,$0150,$0151,$0152,$0153,$0154
selection_ids_6:
        dc.w    $0155,$0156,$0157,$0158,$0159

state_three:
        jsr     routine_ff4d90
        clr.w   ($00ffceb2).l
        move.w  #$015d,d0
        move.w  #$0008,d1
        bra.w   routine_ff4062

substate_one:
        bsr.w   routine_ff4d6e
        bsr.w   routine_ff30a6
        move.b  #$02,(controller_substate_byte).l
        move.l  (active_context).l,d0
        move.l  d0,(saved_context).l
        ; This word begins at the byte state. On the big-endian 68000, masking
        ; with $00FF selects the adjacent byte at $FFCFFB, not the byte just
        ; written at $FFCFFA.
        move.w  (substate_selector_word).l,d0
        andi.w  #$00ff,d0
        lsl.w   #1,d0
        lea     (substate_id_table).l,a1
        move.w  (a1,d0.w),d0
        bsr.w   routine_ff1e80
        bsr.w   routine_ff1910
        bra.w   controller_dispatch

; Indexed by the low byte of the word at $FFCFFA (the byte at $FFCFFB).
; The purpose and valid range of that adjacent selector remain unverified.
substate_id_table:
        dc.w    $0010,$0012,$0013

substate_ff:
        bsr.w   routine_ff30a6
        clr.b   (controller_substate_byte).l
        move.w  (selection_index).l,d0
        lsl.w   #1,d0
        lea     (external_id_table).l,a1
        move.w  (a1,d0.w),d0
        bsr.w   routine_ff1e80
        bsr.w   routine_ff1910
        move.l  (saved_context).l,d0
        move.l  d0,(active_context).l
        bsr.w   routine_ff4d90
        bra.w   controller_dispatch

reset_controller:
        clr.w   (controller_aux_word).l
        clr.w   (controller_state).l
        bsr.w   routine_ff30a6
        move.w  #$015c,d0
        move.w  #$0000,d1
        bra.w   routine_ff4062

; Clears 0x31D bytes at selection_workspace: CLR.B executes once before DBRA,
; then D0 counts from $031C through zero. This routine is reached internally.
clear_selection_workspace:
        lea     (selection_workspace).l,a1
        move.w  #$031c,d0
.clear_loop:
        clr.b   (a1)+
        dbra    d0,.clear_loop
        rts

pending_minus_two:
        cmpi.w  #$0001,($00ffbd02).l
        beq.w   pending_mode_one
        move.w  #$0002,(pending_transition).l
        move.w  #$0002,(controller_state).l
        bra.w   state_two_lookup

pending_mode_one:
        clr.w   (controller_flag_word).l
        clr.w   (controller_aux_word).l
        andi.b  #$ef,(controller_flag_byte).l
        move.w  #$0001,(controller_state).l
        move.w  #$015c,d0
        move.w  #$0000,d1
        bra.w   routine_ff4062

pilot_end:
        ifne    pilot_end-$00ff0308
        fail    "SRUN_A controller pilot size/layout changed"
        endif
