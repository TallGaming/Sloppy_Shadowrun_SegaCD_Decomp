; Select a Word RAM script from the current group and its state byte.
; SRUN_M.PRG +$268A

        org     $00ff268a

script_cursor           equ     $ffc40c
group_id                equ     $ffbd34
offset_tables           equ     $ffcedc
group_state             equ     $ffbea6

jump_current_group_state:
        subq.l  #2,script_cursor.l
        move.w  group_id.l,d0
        lsl.w   #1,d0
        lea     offset_tables.l,a1
        move.w  (a1,d0.w),d0
        andi.l  #$ffff,d0
        addi.l  #$210000,d0
        movea.l d0,a1
        move.w  group_id.l,d0
        lea     group_state.l,a2
        clr.w   d1
        move.b  (a2,d0.w),d1
        lsl.w   #1,d1
        move.w  (a1,d1.w),d1
        andi.l  #$ffff,d1
        addi.l  #$210000,d1
        move.l  d1,script_cursor.l
        rts
