; Draw an action-value frame for COM_23.
; COM_23.P [0x671C,0x6774); 88 bytes in 2 game images.
; Use the action display state to calculate a frame source and call the
; preserved frame-transfer helper. The matched action-value task calls
; this routine. Input and helper bounds remain unproven.

        org     $00ff671c

action_frame_offset            equ     $00ffc3dc
action_frame_mode              equ     $00ffc3de
preserved_frame_transfer       equ     $00ff344c

draw_action_value_frame_com23:
        ; Select the action-value frame.
        movem.l   d0-d5/a0-a2,-(a7)
        tst.w     action_frame_mode.l
        beq.b     draw_action_value_frame_com23_alternate_frame
        cmp.w     action_frame_offset.l,d4
        bcs.b     draw_action_value_frame_com23_alternate_frame
        move.w    d4,d0
        sub.w     action_frame_offset.l,d0
        lsl.w     #$7,d0
        addi.w    #$a000,d0
        bra.w     draw_action_value_frame_com23_draw_frame
draw_action_value_frame_com23_alternate_frame:
        move.w    action_frame_offset.l,d0
        sub.w     d4,d0
        subq.w    #$1,d0
        lsl.w     #$7,d0
        addi.w    #$a800,d0
draw_action_value_frame_com23_draw_frame:
        ; Prepare the frame source and transfer it.
        clr.w     d1
        move.b    (a2),d1
        lsl.w     #$7,d1
        andi.l    #$ffff,d1
        addi.l    #$20e4a0,d1
        movea.l   d1,a1
        move.w    #$40,d1
        bsr.w     preserved_frame_transfer
        movem.l   (a7)+,d0-d5/a0-a2
        rts

draw_action_value_frame_com23_end:
        ifne    draw_action_value_frame_com23_end-draw_action_value_frame_com23-$58
        fail    "draw_action_value_frame_com23 size changed"
        endif
