; Shadowrun (Sega CD, Compile, 1996) -- SRUN_A.P scene initializer
;
; Canonical identity: SRUN_A.P [0x034A, 0x0410), LBA 3682
; Runtime range:      $00FF034A-$00FF0410 (overlay load base $00FF0000)
; Entry evidence:      accepted controller pilot BSR.W at file offset $0048.
;
; The routine clears a fixed RAM workspace, initializes overlay state selected
; by an index, invokes internal services, and performs one literal VDP control
; write.  Names describe operand structure only; gameplay semantics remain
; unverified.  Explicit operand widths preserve the reviewed encodings.

        org     $00ff034a

routine_ff30a6          equ     $00ff30a6
routine_ff04be          equ     $00ff04be
routine_ff053a          equ     $00ff053a
routine_ff42c4          equ     $00ff42c4
routine_ff0308          equ     $00ff0308
routine_ff1910          equ     $00ff1910
routine_ff4312          equ     $00ff4312
workspace_base          equ     $00232800
initializer_pointer     equ     $00ffc3a2
selection_index         equ     $00ffbd22
external_id_table       equ     $00ff0410
selected_id_word        equ     $00ffc354
selected_id_aux_word    equ     $00ffc356
overlay_pointer_value   equ     $00ffc358
overlay_flags           equ     $00ffc352
controller_sentinel     equ     $00ffc422
controller_state        equ     $00ffc448
saved_controller_state  equ     $00ffc3ac
overlay_flag_byte       equ     $00ffc3e0
overlay_value_byte      equ     $00ffc3ea
vdp_control_port        equ     $00c00004
overlay_aux_word        equ     $00ffc44a
overlay_aux_byte        equ     $00ffc3eb

scene_initializer:
        bsr.w   routine_ff30a6
        lea     (workspace_base).l,a1
        move.w  #$2dff,d0
        clr.l   d1
.clear_workspace:
        move.l  d1,(a1)+
        dbra    d0,.clear_workspace
        move.l  #$0003c800,(initializer_pointer).l
        bsr.w   routine_ff04be
        clr.l   ($00ffc49c).l
        clr.l   ($00ffc44c).l
        move.w  (selection_index).l,d0
        lsl.w   #1,d0
        lea     (external_id_table).l,a2
        move.w  (a2,d0.w),(selected_id_word).l
        move.w  #$0000,(selected_id_aux_word).l
        move.l  #$00090000,(overlay_pointer_value).l
        bset.b  #0,(overlay_flags).l
        move.w  #$ffff,(controller_sentinel).l
        bsr.w   routine_ff053a
        jsr     routine_ff42c4(pc)
        jsr     routine_ff0308(pc)
        jsr     routine_ff1910(pc)
        move.w  (controller_state).l,(saved_controller_state).l
        move.w  #$9800,d0
        move.w  #$1000,d1
        movea.l #$00000000,a1
        bsr.w   routine_ff4312
        andi.b  #$ef,(overlay_flag_byte).l
        move.b  #$a8,(overlay_value_byte).l
        move.w  #$8aa8,(vdp_control_port).l
        move.w  #$0000,(overlay_aux_word).l
        andi.b  #$fc,(overlay_aux_byte).l
        ori.b   #$10,(overlay_flag_byte).l
        rts

scene_initializer_end:
        ifne    scene_initializer_end-$00ff0410
        fail    "SRUN_A scene initializer size/layout changed"
        endif
