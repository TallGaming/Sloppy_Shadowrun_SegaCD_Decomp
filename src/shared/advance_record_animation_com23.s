; Advance the COM_23-family record's word-based animation sequence.
; Words in $FE00-$FEFF restart the sequence; $FF00-$FFFF end it with carry set.
; The optional existing frame helper is called when record flag 7 is set.

        org     $00ff329c

existing_frame_helper   equ $00ff3270

advance_record_animation_com23:
        subq.b  #1,$22(a0)
        beq.b   advance_record_animation_com23_read
        clr.w   d0
        andi.w  #$fffe,sr
        rts

advance_record_animation_com23_read:
        clr.w   d0
        move.b  $23(a0),d0
        movea.l $34(a0),a2

advance_record_animation_com23_word:
        move.w  (a2,d0.w),d1
        cmpi.w  #$ff00,d1
        bcc.b   advance_record_animation_com23_end
        cmpi.w  #$fe00,d1
        bcs.b   advance_record_animation_com23_frame
        clr.b   $23(a0)
        clr.w   d0
        bra.b   advance_record_animation_com23_word

advance_record_animation_com23_frame:
        move.b  d1,$22(a0)
        lsr.w   #8,d1
        move.b  d1,$9(a0)
        addq.b  #2,$23(a0)
        btst    #7,$7(a0)
        beq.b   advance_record_animation_com23_ready
        bsr.b   existing_frame_helper

advance_record_animation_com23_ready:
        move.w  #1,d0
        andi.w  #$fffe,sr
        rts

advance_record_animation_com23_end:
        move.w  #1,d0
        ori.w   #1,sr
        rts
