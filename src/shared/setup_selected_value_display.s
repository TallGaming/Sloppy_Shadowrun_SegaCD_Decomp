; Set up a task and its selected-record value display.
; COM_10.P [0x5484,0x5532); 30 identical overlay copies.
;
; A0 is the current record. The allocator receives callback entry+$B8
; and returns a task in A1; carry set returns immediately. On success,
; record byte +$2C is set and the record pointer is stored at task +$30.
; The task gets pairs at +$48: a byte from $FFCE3A shifted left by two,
; followed by a helper-derived value 1..8. The number of pairs is the
; word at $21ABFA, derived from selected-record fields. Task word +$22
; is set to $0201 and sixteen words at $21A800 are cleared.
; D0, D1, D4, D5, A1-A3 and condition codes can change. Other helper
; effects are not established. External calls relative to entry: -$189C
; allocates the task; -$14B4 stages display data; +$CF2 selects a base;
; -$24F0 queues a word; +$1016 initializes display state; -$2228 supplies
; the low three bits of each generated value.

        org     $00ff5484

display_task_callback   equ     $00ff553c
display_data            equ     $00203c00
display_pointer_table   equ     $00ffce86
selected_value_bytes    equ     $00ffce3a
selected_value_count    equ     $0021abfa
value_work_buffer       equ     $0021a800

setup_selected_value_display:
        lea     display_task_callback.l,a1
        bsr.w   setup_selected_value_display-$189c
        bcc.b   .allocated
        rts
.allocated:
        move.b  #$ff,$2c(a0)
        move.l  a0,$30(a1)
        movem.l a1,-(a7)
        lea     display_data.l,a1
        move.w  #$5900,d0
        move.w  #$0400,d1
        bsr.w   setup_selected_value_display-$14b4
        addi.w  #$0800,d0
        bsr.w   setup_selected_value_display-$14b4

        ; Set the same display base in the two selected panel records.
        move.w  #2,d5
        bsr.w   setup_selected_value_display+$cf2
        move.w  #$009c,d0
        movea.l display_pointer_table.l,a2
        movea.l 0(a2,d0.w),a3
        move.w  d5,$04(a3)
        move.w  #$00a0,d1
        movea.l 0(a2,d1.w),a3
        move.w  d5,$04(a3)
        lsr.w   #2,d0
        bsr.w   setup_selected_value_display-$24f0
        bsr.w   setup_selected_value_display+$1016
        movem.l (a7)+,a1

        ; Build the task's two-byte entries from the selected value list.
        movea.l a1,a2
        adda.l  #$00000048,a2
        lea     selected_value_bytes.l,a3
        move.w  selected_value_count.l,d4
        subq.w  #1,d4
.next_value:
        move.b  (a3)+,d0
        lsl.b   #2,d0
        move.b  d0,(a2)+
        bsr.w   setup_selected_value_display-$2228
        andi.b  #7,d0
        addq.w  #1,d0
        move.b  d0,(a2)+
        dbra    d4,.next_value
        move.w  #$0201,$22(a1)

        ; Clear the sixteen-word work area.
        lea     value_work_buffer.l,a2
        move.w  #$000f,d0
.clear_word:
        clr.w   (a2)+
        dbra    d0,.clear_word
        rts

setup_selected_value_display_end:
        ifne    setup_selected_value_display_end-setup_selected_value_display-$ae
        fail    "selected value display setup size changed"
        endif
