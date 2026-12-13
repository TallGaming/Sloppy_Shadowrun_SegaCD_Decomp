; Use the argument for both the Word RAM table index and the state bank index.
; COM_23.P +$2414

        org     $00ff2414

script_cursor           equ     $ffb90c
script_tables           equ     $ffc640
state_bank              equ     $ffb3a4

select_script_table_com23:
        move.w  d0,d2
        lea     script_tables.l,a1
        clr.l   d1
        lsl.w   #1,d0
        move.w  (a1,d0.w),d1
        addi.l  #$210000,d1
        movea.l d1,a1
        lea     state_bank.l,a2
        clr.w   d0
        move.b  (a2,d2.w),d0
        lsl.w   #1,d0
        move.w  (a1,d0.w),d0
        andi.l  #$ffff,d0
        addi.l  #$210000,d0
        move.l  d0,script_cursor.l
        rts
