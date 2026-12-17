; Cycle through attribute slots and handle confirmation or cancellation.
; COM_50.P [$7502,$7596)  |  148 bytes  |  entry evidence +$6bb6

        org      $00ff7502

yield_record                   equ     $00ff3d3a
slot_count                     equ     $00ff67d4
route_option_choice            equ     $00ff77de
navigation_mode_three          equ     $00ff7bfc
navigation_mode_one            equ     $00ff7c04
navigation_mode_two            equ     $00ff7c0c
button_edges                   equ     $00ffc3f9
direction_repeat               equ     $00ffc3fa
current_slot                   equ     $00ffced4

cycle_attribute_slot_com50:
        ; Save the BSR return PC. The repeat handler also enters at cancel or confirm.
        movem.l  (a7)+,d0
        move.l   d0,$38(a0)
        bsr.w    yield_record
        move.b   button_edges.l,d0
        btst     #$4,d0
        bne.b    .cancel
        btst     #$6,d0
        bne.w    .confirm
        move.b   direction_repeat.l,d0
        btst     #$0,d0
        bne.w    .previous
        btst     #$1,d0
        bne.w    .next_slot
        rts

        ; Wrap below zero to the last available attribute slot.
.previous:
        move.w   current_slot.l,d0
        subq.w   #$1,d0
        bpl.b    .store_previous
        move.w   slot_count.l,d0
        subq.w   #$1,d0

.store_previous:
        move.w   d0,current_slot.l
        bsr.w    route_option_choice
        bra.w    navigation_mode_one

        ; Wrap to zero when the increment reaches the slot count.
.next_slot:
        move.w   current_slot.l,d0
        addq.w   #$1,d0
        cmp.w    slot_count.l,d0
        bcs.b    .store_next
        clr.w    d0

.store_next:
        move.w   d0,current_slot.l
        bsr.w    route_option_choice
        bra.w    navigation_mode_one

        ; Cancellation publishes a negative selection.
.cancel:
        bsr.w    navigation_mode_three
        move.w   #$ffff,current_slot.l
        bra.b    .resume_task

.confirm:
        bsr.w    navigation_mode_two

.resume_task:
        movea.l  $38(a0),a2
        move.l   a2,$2(a0)
        jmp      (a2)
