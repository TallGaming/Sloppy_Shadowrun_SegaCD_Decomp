; Rotate a row of display words when the task timer expires.
; COM_23.P [0x2F60,0x2F9A); 58 bytes in two overlays.
; Matched row-rotation setup supplies the pointers, count and timer.
; The display consumer and bounds of the supplied row remain separate.

        org     $00ff2f60

process_display_row_rotation_task_com23:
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
        lea     $ffbda8.l,a1
        move.w  #$ffff,(a1,d0.w)
        rts
