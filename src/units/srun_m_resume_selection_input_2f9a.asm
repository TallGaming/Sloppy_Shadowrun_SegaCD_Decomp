; SRUN_M.PRG +$2F9A | 1 mapped copy.
; Save the BSR return PC at +$38 and install the input poll at +2.
; Wrap the row at +$40 using the count at +$42. Bit 6 confirms.
; Bit 4 cancels when +$46 permits it. Both exits publish the saved PC
; and resume the caller. A plain return keeps the input poll active.

        org     $00ff2f9a

show_cursor              equ     $00ff304e
hide_cursor              equ     $00ff3060
signal_choice            equ     $00ff6330
button_edges             equ     $00ffc3f9
direction_edges          equ     $00ffc3fa

resume_selection_input:
        movem.l (a7)+,d0
        move.l  d0,$38(a0)
        move.l  #poll_input,$2(a0)

poll_input:
        move.b  button_edges.l,d0
        btst.l  #$6,d0
        bne.w   accept_row
        tst.w   $46(a0)
        beq.w   check_direction
        btst.l  #$4,d0
        bne.w   cancel_row

check_direction:
        move.b  direction_edges.l,d0
        btst.l  #$0,d0
        bne.b   previous_row
        btst.l  #$1,d0
        bne.b   next_row
        rts

previous_row:
        bsr.w   hide_cursor
        move.w  $40(a0),d0
        subq.w  #$1,d0
        bpl.b   save_previous
        move.w  $42(a0),d0
        subq.w  #$1,d0

save_previous:
        move.w  d0,$40(a0)
        bsr.w   show_cursor
        move.w  #$1,d0
        bra.w   signal_choice

next_row:
        bsr.w   hide_cursor
        move.w  $40(a0),d0
        addq.w  #$1,d0
        cmp.w   $42(a0),d0
        bne.b   save_next
        clr.w   d0

save_next:
        move.w  d0,$40(a0)
        bsr.w   show_cursor
        move.w  #$1,d0
        bra.w   signal_choice

accept_row:
        move.w  #$2,d0
        bsr.w   signal_choice
        clr.b   $2d(a0)
        movea.l $38(a0),a2
        move.l  a2,$2(a0)
        jmp     (a2)

cancel_row:
        move.w  #$3,d0
        bsr.w   signal_choice
        move.b  #$ff,$2d(a0)
        movea.l $38(a0),a2
        move.l  a2,$2(a0)
        jmp     (a2)
