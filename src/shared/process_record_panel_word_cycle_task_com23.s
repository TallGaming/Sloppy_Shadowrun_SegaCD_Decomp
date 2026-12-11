; Cycle two record-panel words while their display state is active.
 ; COM_23.P [0x749E,0x74EE); the word table remains separate.
 ; Matched panel tasks update the same panel words and pending flag.

        org     $00ff749e

panel_active       equ $00ffc6fa
panel_words        equ $00ff74ee
panel_word_a       equ $00ffbdfa
panel_word_b       equ $00ffbe0a
panel_pending      equ $00ffbdac
end_record_task    equ $00ff3108

process_record_panel_word_cycle_task_com23:
        tst.w   panel_active.l
        beq.w   end_record_task
        subq.b  #1,$22(a0)
        beq.b   .update
        rts
.update:
        move.b  #8,$22(a0)
        lea     panel_words.l,a2
.next_word:
        clr.w   d1
        move.b  $23(a0),d1
        lsl.w   #1,d1
        move.w  (a2,d1.w),d0
        cmpi.w  #$ffff,d0
        bne.b   .publish
        clr.b   $23(a0)
        bra.b   .next_word
.publish:
        move.w  d0,panel_word_a.l
        move.w  d0,panel_word_b.l
        move.w  #$ffff,panel_pending.l
        addq.b  #1,$23(a0)
        rts
