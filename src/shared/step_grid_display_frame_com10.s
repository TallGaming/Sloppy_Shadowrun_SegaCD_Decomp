; COM_10.P +$A362 | 32 mapped copies.
; Count down the frame duration. Words below $FE00 hold a frame and duration.
; An $FE prefix repeats the sequence. An $FF prefix returns carry set.

        org     $00ffa362

apply_frame              equ     $00ffa338

step_grid_display_frame:
        subq.b  #$1,$22(a0)
        beq.b   read_frame
        clr.w   d0
        andi.w  #$fffe,sr
        rts

read_frame:
        clr.w   d0
        move.b  $23(a0),d0
        movea.l $34(a0),a2

read_word:
        move.w  0(a2,d0.w),d1
        cmpi.w  #$ff00,d1
        bcc.b   end_sequence
        cmpi.w  #$fe00,d1
        bcs.b   install_frame
        clr.b   $23(a0)
        clr.w   d0
        bra.b   read_word

install_frame:
        move.b  d1,$22(a0)
        lsr.w   #$8,d1
        move.b  d1,$9(a0)
        addq.b  #$2,$23(a0)
        bsr.b   apply_frame
        move.w  #$1,d0
        andi.w  #$fffe,sr
        rts

end_sequence:
        move.w  #$1,d0
        ori.w   #$1,sr
        rts
