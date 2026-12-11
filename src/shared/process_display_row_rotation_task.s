; Rotate a row of display words when the task timer expires.
; COM_10.P [0x2AB8,0x2AF2); 58 bytes in 37 overlays.
; Matched row-rotation setup supplies the pointers, count and timer.
; The display consumer and bounds of the supplied row remain separate.

        org     $00ff2ab8

process_display_row_rotation_task:
        subq.w  #1,$22(a0)
        beq.b   .rotate
        rts
.rotate:
        move.w  $28(a0),$22(a0)
        movea.l $a(a0),a1
        movea.l $e(a0),a2
        move.w  $26(a0),d6
        move.w  (a2),d1
.shift_word:
        move.w  -$2(a2),(a2)
        subq.l  #2,a2
        dbra    d6,.shift_word
        move.w  d1,(a1)
        move.w  $1e(a0),d0
        lea     $ffc8a8.l,a1
        move.w  #$ffff,(a1,d0.w)
        rts
