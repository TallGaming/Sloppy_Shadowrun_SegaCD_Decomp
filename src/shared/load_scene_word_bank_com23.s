; Load sixteen words for banks 2 to 5 and eight words for group and extra records.
; COM_23.P +$2042

        org     $00ff2042

script_cursor           equ     $ffb90c
current_group           equ     $ffb232
group_banks             equ     $ffb2a4
word_banks              equ     $ffb3a4
extra_bank              equ     $ffb3d4

load_scene_word_bank_com23:
        movea.l script_cursor.l,a0
        cmpi.w  #2,d0
        bcs.b   .group
        cmpi.w  #6,d0
        beq.b   .extra
        subq.w  #2,d0
        lsl.w   #5,d0
        andi.l  #$ffff,d0
        addi.l  #word_banks,d0
        movea.l d0,a1
        move.w  #15,d0
.copy_word_banks:
        move.w  (a0)+,(a1)+
        dbra    d0,.copy_word_banks
        move.l  a0,script_cursor.l
        rts

.group:
        move.w  current_group.l,d1
        lsl.w   #8,d0
        lsl.w   #4,d1
        add.w   d1,d0
        andi.l  #$ffff,d0
        addi.l  #group_banks,d0
        movea.l d0,a1
        move.w  #7,d0
.copy_group_banks:
        move.w  (a0)+,(a1)+
        dbra    d0,.copy_group_banks
        move.l  a0,script_cursor.l
        rts

.extra:
        move.w  (a0)+,d0
        lsl.w   #4,d0
        andi.l  #$ffff,d0
        addi.l  #extra_bank,d0
        movea.l d0,a1
        move.w  #7,d0
.copy_extra_bank:
        move.w  (a0)+,(a1)+
        dbra    d0,.copy_extra_bank
        move.l  a0,script_cursor.l
        rts
