; Shadowrun Sega CD -- append a word to a 16-slot queue
;
; Canonical spans include SRUN_M.PRG [0x58EA,0x5920) and
; SRUN_X.P [0x2A4E,0x2A84). D0 supplies the word. A full queue returns
; carry set. A successful append returns carry clear and preserves D1/A2.
; The success path masks interrupts for the update, then clears the mask.

        org     $00ff58ea

word_queue_count        equ     $00ffc93a

append_word_to_16_slot_queue:
        cmpi.w  #$0010,word_queue_count.l
        bcs.b   .has_room
        ori.w   #$0001,sr
        rts

.has_room:
        ori.w   #$0700,sr
        movem.l d1/a2,-(a7)
        lea.l   word_queue_count.l,a2
        move.w  (a2),d1
        addq.w  #1,(a2)
        lsl.w   #1,d1
        move.w  d0,$02(a2,d1.w)
        movem.l (a7)+,d1/a2
        andi.w  #$f8ff,sr
        andi.w  #$fffe,sr
        rts

append_word_to_16_slot_queue_end:
        ifne    append_word_to_16_slot_queue_end-append_word_to_16_slot_queue-$36
        fail    "word queue append size changed"
        endif
