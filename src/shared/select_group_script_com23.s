; Use the group table and the first bank byte to select a script offset.
; COM_23.P +$2452

        org     $00ff2452

script_cursor           equ     $ffb90c
group_id                equ     $ffb232
group_tables            equ     $ffc640
branch_bank             equ     $ffb3a4

select_group_script_com23:
        subq.l  #2,script_cursor.l
        move.w  group_id.l,d0
        lsl.w   #1,d0
        lea     group_tables.l,a1
        move.w  (a1,d0.w),d0
        andi.l  #$ffff,d0
        addi.l  #$210000,d0
        movea.l d0,a1
        move.w  group_id.l,d0
        lea     branch_bank.l,a2
; D1 is cleared before indexing. The second group read does not select this byte.
        clr.w   d1
        move.b  (a2,d1.w),d1
        lsl.w   #1,d1
        move.w  (a1,d1.w),d1
        addi.l  #$210000,d1
        move.l  d1,script_cursor.l
        rts
