; Prepare COM_50 selected-record action display fields.
; COM_50.P [0x5FBE,0x6020), mapped caller +0x42E4. Its record fields and
; setup match the maintained COM_68 variant. The existing handlers and
; record bounds remain outside this unit.

        org     $00ff5fbe

action_value            equ     $0021ac00
action_display_value    equ     $0021ac36
display_record_table    equ     $00ffce86
zero_action_handler     equ     $00ff60a8
setup_display_record    equ     $00ff61c6
queue_display_word      equ     $00ff2f94
continue_action_display equ     $00ff623c

com_50_prepare_action_display_5fbe:
        tst.w   action_value.l
        beq.w   zero_action_handler
        move.w  #$1a8,d0
        move.w  #3,d5
        bsr.w   setup_display_record
        movea.l display_record_table.l,a3
        movea.l 0(a3,d0.w),a3
        move.w  action_display_value.l,d1
        move.b  d1,$02(a3)
        move.w  d5,$04(a3)
        lsl.w   #1,d1
        add.w   d1,d5
        move.w  d5,$10(a3)
        sub.w   d1,d5
        addi.w  #$100,d5
        move.w  d5,$1c(a3)
        addi.w  #$1c,d5
        movem.l d5,-(a7)
        addq.w  #4,d5
        move.w  d5,$28(a3)
        lsr.w   #2,d0
        bsr.w   queue_display_word
        movem.l (a7)+,d5
        move.w  action_value.l,d1
        bra.w   continue_action_display

com_50_prepare_action_display_5fbe_end:
        ifne    com_50_prepare_action_display_5fbe_end-com_50_prepare_action_display_5fbe-$62
        fail    "COM_50 action display setup size changed"
        endif
