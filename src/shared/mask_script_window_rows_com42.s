; COM_42.P +$8084 | 3 mapped copies.
; Apply the current eight-longword mask to 49 rows in Word RAM.
; Advance the script task to the next mask for the next tick.

        org     $00ff8084

window_rows              equ     $00200200

mask_script_window_rows:
        lea.l   window_rows.l,a2
        move.w  #$30,d7

next_row:
        move.w  #$7,d6
        movea.l $34(a0),a4

mask_longword:
        move.l  (a2),d0
        and.l   (a4)+,d0
        move.l  d0,(a2)+
        dbra    d6,mask_longword
        dbra    d7,next_row
        addi.l  #$20,$34(a0)
        rts
