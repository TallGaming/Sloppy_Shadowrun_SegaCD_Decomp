 ; Process directional, confirm and cancel input for a stream panel.
 ; COM_68.P [0x28F4,0x29A8); overlay-local panel input.
 ; The matched panel task calls the first entry. The second entry resumes
 ; the same task with its return PC saved in record field $38.
 ; Each terminal jump restores that saved continuation to field $02.

        org     $00ff28f4

controller_input        equ $00ffc3f9
controller_direction    equ $00ffc3fa
clear_selection_marker  equ $00ff29ba
show_selection_marker   equ $00ff29a8
publish_input_action    equ $00ff8fb0

com_68_process_stream_panel_input_28f4:
        movem.l (a7)+,d0
        move.l  d0,$38(a0)
        move.l  #com_68_process_stream_panel_input_poll_2904,$2(a0)
com_68_process_stream_panel_input_poll_2904:
        move.b  controller_input.l,d0
        btst    #6,d0
        bne.w   .confirm
        tst.w   $46(a0)
        beq.w   .direction
        btst    #4,d0
        bne.w   .cancel
.direction:
        move.b  controller_direction.l,d0
        btst    #0,d0
        bne.b   .previous
        btst    #1,d0
        bne.b   .next
        rts
.previous:
        bsr.w   clear_selection_marker
        move.w  $40(a0),d0
        subq.w  #1,d0
        bpl.b   .save_previous
        move.w  $42(a0),d0
        subq.w  #1,d0
.save_previous:
        move.w  d0,$40(a0)
        bsr.w   show_selection_marker
        move.w  #1,d0
        bra.w   publish_input_action
.next:
        bsr.w   clear_selection_marker
        move.w  $40(a0),d0
        addq.w  #1,d0
        cmp.w   $42(a0),d0
        bne.b   .save_next
        clr.w   d0
.save_next:
        move.w  d0,$40(a0)
        bsr.w   show_selection_marker
        move.w  #1,d0
        bra.w   publish_input_action
.confirm:
        move.w  #2,d0
        bsr.w   publish_input_action
        clr.b   $2d(a0)
        movea.l $38(a0),a2
        move.l  a2,$2(a0)
        jmp     (a2)
.cancel:
        move.w  #3,d0
        bsr.w   publish_input_action
        move.b  #$ff,$2d(a0)
        movea.l $38(a0),a2
        move.l  a2,$2(a0)
        jmp     (a2)
