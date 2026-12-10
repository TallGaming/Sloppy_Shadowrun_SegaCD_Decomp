; Select a record-choice entry by its byte index and entry stride.
; Copy the 20-byte field at +$12 to A4 and leave A3 at the selected entry.

        org     $00ffaf88

copy_record_choice_data:
        andi.w  #$ff,d0
        mulu.w  d1,d0
        adda.l  d0,a3
        movem.l a3,-(a7)
        adda.l  #$12,a3
        move.w  #$13,d1

copy_record_choice_data_loop:
        move.b  (a3)+,(a4)+
        dbra    d1,copy_record_choice_data_loop
        movem.l (a7)+,a3
        rts
