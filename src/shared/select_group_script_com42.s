; Use the first word bank as a table of group offsets in Word RAM.
; COM_42.P +$227C

        org     $00ff227c

script_cursor           equ     $ffba0c
group_id                equ     $ffb232
word_bank               equ     $ffb478

select_group_script_com42:
        subq.l  #2,script_cursor.l
        move.w  group_id.l,d0
        lea     word_bank.l,a1
        clr.l   d1
        lsl.w   #1,d0
        move.w  (a1,d0.w),d1
        addi.l  #$210000,d1
        move.l  d1,script_cursor.l
        rts
