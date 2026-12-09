; Update the value panels for two selected records.
; COM_10.P [0x5F6E,0x6060); 30 identical overlay copies.
;
; Entry +0x00 reads the current panel values. Entry +0x62 takes D0.W as
; a byte offset into the pointer table at $FFCE86. Entry +0xC4 consumes
; the caller's return PC and stores it in record A0+$38 before resuming
; through the external continuation. Entries +0xE2 and +0xEA select
; offsets $0180 and $0184 and join entry +0x62. The latter is also the
; zero-value path from entry +0x00.
; D0, D1, D5 and A3 are changed; other helper effects are not established.
; Panel fields are byte +$02/+$16 and words +$04/+$10/+$18/+$1C/+$24/
; +$28/+$30. The value words at $21AC34/$21AC36 derive from selected
; record byte +$44; $21AC00 is a separately derived display value.
; External targets relative to entry: +$208 selects a display base;
; -$2FDA queues a word; +$27E renders a value; -$2284 waits or saves a
; continuation; absolute JMP -$3E4 resumes the saved continuation.

        org     $00ff5f6e

display_pointer_table   equ     $00ffce86
first_record_value      equ     $0021ac34
second_record_value     equ     $0021ac36
panel_value             equ     $0021ac00
resume_continuation     equ     $00ff5b8a

update_record_value_panels:
        tst.w   panel_value.l
        beq.w   update_record_value_pair_0184
        move.w  #$01a8,d0
        move.w  #3,d5
        bsr.w   update_record_value_panels+$208
        movea.l display_pointer_table.l,a3
        movea.l 0(a3,d0.w),a3
        move.w  second_record_value.l,d1
        move.b  d1,$02(a3)
        move.w  d5,$04(a3)
        lsl.w   #1,d1
        add.w   d1,d5
        move.w  d5,$10(a3)
        sub.w   d1,d5
        addi.w  #$0100,d5
        move.w  d5,$1c(a3)
        addi.w  #$001c,d5
        movem.l d5,-(a7)
        addq.w  #4,d5
        move.w  d5,$28(a3)
        lsr.w   #2,d0
        bsr.w   update_record_value_panels-$2fda
        movem.l (a7)+,d5
        move.w  panel_value.l,d1
        bra.w   update_record_value_panels+$27e

; Entry +0x62: fill the paired panel selected by D0.W.
update_record_value_pair:
        move.w  #3,d5
        bsr.w   update_record_value_panels+$208
        movea.l display_pointer_table.l,a3
        movea.l 0(a3,d0.w),a3
        move.w  first_record_value.l,d1
        move.b  d1,$02(a3)
        move.w  d5,$04(a3)
        movem.l d5,-(a7)
        lsl.w   #1,d1
        add.w   d1,d5
        move.w  d5,$10(a3)
        addq.w  #4,d5
        move.w  second_record_value.l,d1
        move.b  d1,$16(a3)
        move.w  d5,$18(a3)
        lsl.w   #1,d1
        add.w   d1,d5
        move.w  d5,$24(a3)
        movem.l (a7)+,d5
        addi.w  #$0100,d5
        movem.l d5,-(a7)
        addq.w  #4,d5
        move.w  d5,$30(a3)
        lsr.w   #2,d0
        bsr.w   update_record_value_panels-$2fda
        movem.l (a7)+,d5
        rts

; Entry +0xC4: save the return PC and run the continuation sequence.
resume_record_value_panels:
        movem.l (a7)+,d0
        move.l  d0,$38(a0)
        move.w  #$0029,d0
        bsr.w   update_record_value_panels-$2fda
        bsr.w   update_record_value_pair_0180
        bsr.w   update_record_value_panels-$2284
        jmp     resume_continuation.l

; Entry +0xE2: select the first fixed panel offset.
update_record_value_pair_0180:
        move.w  #$0180,d0
        bra.w   update_record_value_pair

; Entry +0xEA: select the second fixed panel offset.
update_record_value_pair_0184:
        move.w  #$0184,d0
        bra.w   update_record_value_pair

update_record_value_panels_end:
        ifne    update_record_value_pair-update_record_value_panels-$62
        fail    "paired panel entry changed"
        endif
        ifne    resume_record_value_panels-update_record_value_panels-$c4
        fail    "panel continuation entry changed"
        endif
        ifne    update_record_value_pair_0180-update_record_value_panels-$e2
        fail    "first fixed panel entry changed"
        endif
        ifne    update_record_value_pair_0184-update_record_value_panels-$ea
        fail    "second fixed panel entry changed"
        endif
        ifne    update_record_value_panels_end-update_record_value_panels-$f2
        fail    "record value panels size changed"
        endif
