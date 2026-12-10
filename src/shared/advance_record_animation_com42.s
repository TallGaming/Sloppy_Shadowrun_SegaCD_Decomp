; Advance a scene record through its word-based animation sequence.
; A $FE00-class word restarts the sequence; $FF00-class words end it.
; Carry reports the end condition. The optional frame helper stays separate.

        org     $00ff389a

existing_frame_helper   equ $00ff38fc

advance_record_animation_com42:
        subq.b  #1,$22(a0)
        beq.b   advance_record_animation_com42_read
        clr.w   d0
        andi.w  #$fffe,sr
        rts

advance_record_animation_com42_read:
        clr.w   d0
        move.b  $23(a0),d0
        movea.l $34(a0),a2

advance_record_animation_com42_word:
        move.w  (a2,d0.w),d1
        cmpi.w  #$ff00,d1
        bcc.b   advance_record_animation_com42_end
        cmpi.w  #$fe00,d1
        bcs.b   advance_record_animation_com42_frame
        clr.b   $23(a0)
        clr.w   d0
        bra.b   advance_record_animation_com42_word

advance_record_animation_com42_frame:
        move.b  d1,$22(a0)
        lsr.w   #8,d1
        add.b   $31(a0),d1
        move.b  d1,$9(a0)
        addq.b  #2,$23(a0)
        btst    #6,$7(a0)
        beq.b   advance_record_animation_com42_ready
        bsr.w   existing_frame_helper

advance_record_animation_com42_ready:
        move.w  #1,d0
        andi.w  #$fffe,sr
        rts

advance_record_animation_com42_end:
        move.w  #1,d0
        ori.w   #1,sr
        rts
