; Shadowrun Sega CD -- COM_68.P queue a selected-record display frame through the preserved transfer helper
;
; Canonical [0x59A6,0x59FE), 88 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x5934, +0x598C enter this routine.
; The layout and game-record or grid data match the maintained queue_record_display_frame path.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff59a6

frame_split_position    equ     $0021abfc
frame_split_enabled     equ     $0021abfe
frame_data              equ     $0020d4c0

com_68_queue_record_display_frame_59a6:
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
        bsr.w   com_68_queue_record_display_frame_59a6-$17ac
        movem.l (a7)+,d0-d5/a0-a2
        rts

com_68_queue_record_display_frame_59a6_end:
        ifne    com_68_queue_record_display_frame_59a6_end-com_68_queue_record_display_frame_59a6-$58
        fail    "record display frame size changed"
        endif
