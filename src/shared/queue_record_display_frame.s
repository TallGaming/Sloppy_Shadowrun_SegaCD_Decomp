; Shadowrun Sega CD -- queue a selected-record display frame
;
; COM_10.P [0x56A0,0x56F8); 88 bytes in 31 COM overlays.
; D4.W is a display-list position and A2 points to a frame index byte.
; Words $21ABFC/$21ABFE select the destination calculation. The frame
; source is $20D4C0 + frame index*$80; the separate helper at entry-$16D0
; receives A1 as source, D0.W as destination and D1.W as $40 words.
; The helper, including its different COM_50.P variant, stays preserved.
; D0-D5 and A0-A2 are saved and restored; other helper effects and the
; caller's list/frame bounds are not established. Condition codes change.
; There is no direct VDP access in this routine.

        org     $00ff56a0

frame_split_position    equ     $0021abfc
frame_split_enabled     equ     $0021abfe
frame_data              equ     $0020d4c0

queue_record_display_frame:
        movem.l d0-d5/a0-a2,-(a7)
        tst.w   frame_split_enabled.l
        beq.b   .lower_frame
        cmp.w   frame_split_position.l,d4
        bcs.b   .lower_frame
        move.w  d4,d0
        sub.w   frame_split_position.l,d0
        lsl.w   #7,d0
        addi.w  #$5900,d0
        bra.w   .queue_frame
.lower_frame:
        move.w  frame_split_position.l,d0
        sub.w   d4,d0
        subq.w  #1,d0
        lsl.w   #7,d0
        addi.w  #$6100,d0
.queue_frame:
        clr.w   d1
        move.b  (a2),d1
        lsl.w   #7,d1
        andi.l  #$0000ffff,d1
        addi.l  #frame_data,d1
        movea.l d1,a1
        move.w  #$0040,d1
        bsr.w   queue_record_display_frame-$16d0
        movem.l (a7)+,d0-d5/a0-a2
        rts

queue_record_display_frame_end:
        ifne    queue_record_display_frame_end-queue_record_display_frame-$58
        fail    "record display frame size changed"
        endif
