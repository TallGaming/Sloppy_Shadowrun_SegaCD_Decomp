; Fetch the group offset and replace the scene script cursor.
; COM_42.P +$2260

        org     $00ff2260

group_offsets              equ     $00ffb478
script_cursor              equ     $00ffba0c

jump_to_indexed_group_script_com42:
        lea.l     group_offsets.l,a1
        clr.l     d1
        lsl.w     #$1,d0
        move.w    (a1,d0.w),d1
        addi.l    #$210000,d1
        move.l    d1,script_cursor.l
        rts
