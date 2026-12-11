; Cycle two record-panel words while their display state is active.
 ; COM_42.P [0x78B4,0x7904); the word table remains separate.
 ; Matched panel tasks update the same panel words and pending flag.

        org     $00ff78b4

panel_active       equ $00ffc794
panel_words        equ $00ff7904
panel_word_a       equ $00ffbefa
panel_word_b       equ $00ffbf0a
panel_pending      equ $00ffbeac
end_record_task    equ $00ff36ac

process_record_panel_word_cycle_task_com42:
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
