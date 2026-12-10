; Prepare COM_68 selected-record action display fields.
; COM_68.P [0x626E,0x62D0), called from the matched action task.
; A zero action value branches to an existing handler. Otherwise call the
; setup helper, index the display-record table, write record fields and
; call the existing queue helper. Tail-branch with the action value in D1.
; Referenced helpers, targets and record bounds remain outside this unit.

        org     $00ff626e

action_value            equ     $0021ac00
action_display_value    equ     $0021ac36
display_record_table    equ     $00ffce86
zero_action_handler     equ     $00ff6358
setup_display_record    equ     $00ff6476
queue_display_word      equ     $00ff31e8
continue_action_display equ     $00ff64ec

com_68_prepare_action_display_626e:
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

com_68_prepare_action_display_626e_end:
        ifne    com_68_prepare_action_display_626e_end-com_68_prepare_action_display_626e-$62
        fail    "COM_68 action display setup size changed"
        endif
