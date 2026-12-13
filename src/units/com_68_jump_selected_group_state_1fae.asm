; Use the group in D0 to look up its current script in Word RAM.
; COM_68.P +$1FAE

        org     $00ff1fae

script_cursor           equ     $ffc40c
offset_tables           equ     $ffcee0
group_state             equ     $ffbea6

com_68_jump_selected_group_state_1fae:
        move.w  d0,d2
        lea     offset_tables.l,a1
        clr.l   d1
        lsl.w   #1,d0
        move.w  (a1,d0.w),d1
        addi.l  #$210000,d1
        movea.l d1,a1
        lea     group_state.l,a2
        clr.w   d0
        move.b  (a2,d2.w),d0
        lsl.w   #1,d0
        move.w  (a1,d0.w),d0
        andi.l  #$ffff,d0
        addi.l  #$210000,d0
        move.l  d0,script_cursor.l
        rts
