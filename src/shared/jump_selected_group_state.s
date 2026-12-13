; Use the group in D0 to look up its current script in Word RAM.
; SRUN_M.PRG +$264C

        org     $00ff264c

script_cursor           equ     $ffc40c
offset_tables           equ     $ffcedc
group_state             equ     $ffbea6

jump_selected_group_state:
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
