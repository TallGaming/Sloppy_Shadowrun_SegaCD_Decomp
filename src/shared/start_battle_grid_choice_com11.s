; Select an input callback from battle mode and copy the actor coordinates.
; COM_11.P [$980e,$98ca)  |  188 bytes  |  entry evidence +$9386
; A0 points to the task record. Calls use the COM_11 RAM layout.

        org      $00ff980e

choice_mode                    equ     $0021aae4
selected_value                 equ     $0021aaf2
battle_mode                    equ     $0021abec
append_queue_word              equ     $00ff2f94
register_record                equ     $00ff3be8
position_record                equ     $00ff4eac
grid_input_task                equ     $00ff98ca
derive_view_bounds             equ     $00ff9ae2
alternate_input_task           equ     $00ff9bee

start_battle_grid_choice_com11:
        ; Mode four uses the alternate callback for choice modes zero, two and five.
        cmpi.w   #$4,battle_mode.l
        bne.b    .normal_input
        cmpi.w   #$0,choice_mode.l
        beq.b    .copy_choice
        cmpi.w   #$2,choice_mode.l
        beq.b    .copy_choice
        cmpi.w   #$5,choice_mode.l
        bne.b    .normal_input

.copy_choice:
        clr.w    d0
        move.b   $4f(a0),d0
        move.w   d0,selected_value.l
        bra.w    .alternate_input

.normal_input:
        lea      grid_input_task.l,a1
        bsr.w    register_record
        bcc.b    .link_actor
        rts

        ; A1 is the child record. Keep its parent at +$30.
.link_actor:
        move.l   a0,$30(a1)
        move.b   #$ff,$2c(a0)
        move.b   $42(a0),d0
        move.b   $43(a0),d1
        move.b   d0,$42(a1)
        move.b   d1,$43(a1)
        move.b   #$a3,$6(a1)
        move.w   #$1,$8(a1)
        movem.l  a0,-(a7)
        movea.l  a1,a0
        bsr.w    position_record
        move.w   #$8e00,d0
        bsr.w    append_queue_word
        bsr.w    derive_view_bounds
        movem.l  (a7)+,a0
        rts

        ; This path copies the cell without setting up the normal view.
.alternate_input:
        lea      alternate_input_task.l,a1
        bsr.w    register_record
        bcc.b    .link_alternate
        rts

.link_alternate:
        move.l   a0,$30(a1)
        move.b   #$ff,$2c(a0)
        move.b   $42(a0),d0
        move.b   $43(a0),d1
        move.b   d0,$42(a1)
        move.b   d1,$43(a1)
        movem.l  a0,-(a7)
        movea.l  a1,a0
        movem.l  (a7)+,a0
        rts
