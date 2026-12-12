; COM_10.P +$A338 | 31 mapped copies.
; Use the grid record bank at +8 and the frame at +9.
; Each eight-byte entry supplies a pointer and two request words.

        org     $00ffa338

submit_frame             equ     $00ff3fd0
frame_banks              equ     $00ffce92

apply_grid_display_frame:
        clr.w   d0
        move.b  $8(a0),d0
        lsl.w   #$2,d0
        movea.l frame_banks.l,a2
        movea.l 0(a2,d0.w),a2
        clr.l   d0
        move.b  $9(a0),d0
        subi.w  #$10,d0
        lsl.w   #$3,d0
        adda.l  d0,a2
        movea.l (a2)+,a1
        move.w  (a2)+,d0
        move.w  (a2)+,d1
        bra.w   submit_frame
