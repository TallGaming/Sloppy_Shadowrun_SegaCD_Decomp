; The cell constructors publish this 128-byte record index to $21ABD8.
; COM_68.P +$67D8

        org     $00ff67d8

record_pool             equ     $00ffd000

com_68_selected_record_index_67d8:
        move.l  a1,d0
        subi.l  #record_pool,d0
        lsr.l   #7,d0
        rts
