; Draw a scaled record-choice value.
; COM_23.P [0x739C,0x73CE); 50 bytes in 8 game images.
; Scale the input with task words +$12 and +$20, then call the
; existing display helpers. The matched record-choice display list
; calls this routine. Helper and task bounds remain unproven.

        org     $00ff739c

prepare_scaled_display         equ     $00ff7a8a
draw_scaled_display            equ     $00ff7aac

draw_scaled_record_choice_value:
        ; Calculate and draw the scaled record-choice value.
        movem.l   d0/d4-d6/a1-a2,-(a7)
        movem.l   d1,-(a7)
        andi.w    #$ff,d0
        move.w    $12(a0),d1
        mulu.w    d1,d0
        move.w    $20(a0),d1
        bsr.w     prepare_scaled_display
        movem.l   (a7)+,d0
        addq.w    #$2,d5
        andi.w    #$f,d0
        addi.w    #$30,d0
        bsr.w     draw_scaled_display
        movem.l   (a7)+,d0/d4-d6/a1-a2
        rts

draw_scaled_record_choice_value_end:
        ifne    draw_scaled_record_choice_value_end-draw_scaled_record_choice_value-$32
        fail    "draw_scaled_record_choice_value size changed"
        endif
