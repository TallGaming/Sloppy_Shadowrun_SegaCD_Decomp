; COM_50.P +$681A | 1 mapped copy.
; The selected record task waits on +$2C. Link the new child to A0
; and set the display word only after registration succeeds.

        org     $00ff681a

create_task              equ     $00ff3c38
display_word             equ     $00ff67da
child_callback           equ     $00ff6840
prepare_child            equ     $00ffb344

start_selected_record_child:
        lea.l   child_callback.l,a1
        bsr.w   create_task
        bcc.b   link_child
        rts

link_child:
        move.l  a0,$30(a1)
        move.b  #$ff,$2c(a0)
        move.w  #$8280,display_word.l
        bsr.w   prepare_child
        rts
