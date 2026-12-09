; Queue an action-display frame through the preserved transfer helper.
; COM_42.P [0x6B7A,0x6BD2); 88 bytes in 6 overlays.
; D4.W is a frame-list position and A2 points to a frame index byte.
; The split state at $FFC4DC/$FFC4DE chooses the destination; the source
; is $20E4A0 plus the index times $80. The helper at +$39EE is the
; preserved frame-transfer variant and remains outside this source.
; Frame-list bounds and helper effects are not established.

        org     $00ff6b7a

frame_split_enabled            equ     $00ffc4de
frame_split_position           equ     $00ffc4dc
frame_data                     equ     $0020e4a0
preserved_frame_transfer       equ     $00ff39ee

queue_action_display_frame:
        ; Select the destination using the frame split.
        movem.l   d0-d5/a0-a2,-(a7)
        tst.w     frame_split_enabled.l
        beq.b     queue_action_display_frame_lower_frame
        cmp.w     frame_split_position.l,d4
        bcs.b     queue_action_display_frame_lower_frame
        move.w    d4,d0
        sub.w     frame_split_position.l,d0
        lsl.w     #$7,d0
        addi.w    #$a000,d0
        bra.w     queue_action_display_frame_queue_frame
queue_action_display_frame_lower_frame:
        move.w    frame_split_position.l,d0
        sub.w     d4,d0
        subq.w    #$1,d0
        lsl.w     #$7,d0
        addi.w    #$a800,d0
queue_action_display_frame_queue_frame:
        ; Compute the frame source and call the preserved transfer helper.
        clr.w     d1
        move.b    (a2),d1
        lsl.w     #$7,d1
        andi.l    #$ffff,d1
        addi.l    #frame_data,d1
        movea.l   d1,a1
        move.w    #$40,d1
        bsr.w     preserved_frame_transfer
        movem.l   (a7)+,d0-d5/a0-a2
        rts

queue_action_display_frame_end:
        ifne    queue_action_display_frame_end-queue_action_display_frame-$58
        fail    "queue_action_display_frame size changed"
        endif
