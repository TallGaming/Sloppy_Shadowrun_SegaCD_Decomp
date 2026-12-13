; Fill the current group record with the argument and three more script words.
; COM_42.P +$2EB0

        org     $00ff2eb0

script_cursor           equ     $ffba0c
group_id                equ     $ffb232
records                 equ     $ffb680

store_group_record_com42:
        move.w  group_id.l,d1
        lsl.w   #3,d1
        lea     records.l,a1
        adda.w  d1,a1
        movea.l script_cursor.l,a0
        move.w  d0,(a1)+
        move.w  #2,d4
.copy:
        move.w  (a0)+,(a1)+
        dbra    d4,.copy
        move.l  a0,script_cursor.l
        rts
