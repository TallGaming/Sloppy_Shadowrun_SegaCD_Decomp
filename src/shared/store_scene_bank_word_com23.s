; Write a script value to the specified record and word in a scene bank.
; COM_23.P +$2198

        org     $00ff2198

script_cursor           equ     $ffb90c
current_group           equ     $ffb232
group_banks             equ     $ffb2a4
word_banks              equ     $ffb3a4
extra_bank              equ     $ffb3d4
visits                  equ     $ffb29c

store_scene_bank_word_com23:
        movea.l script_cursor.l,a0
        cmpi.w  #2,d0
        bcs.b   .group
        cmpi.w  #6,d0
        beq.b   .extra
        cmpi.w  #2,d0
        bne.b   .indexed
        move.w  visits.l,d1
        move.w  (a0),d2
        bclr    d2,d1
        move.w  d1,visits.l
.indexed:
        subq.w  #2,d0
        lsl.w   #5,d0
        move.w  (a0)+,d1
        lsl.w   #1,d1
        add.w   d0,d1
        lea     word_banks.l,a1
        move.w  (a0)+,(a1,d1.w)
        move.l  a0,script_cursor.l
        rts

; Banks 0 and 1 accept $FFFF to select the current group.
.group:
        lsl.w   #8,d0
        move.w  (a0)+,d1
        cmpi.w  #$ffff,d1
        bne.b   .offset
        move.w  current_group.l,d1
.offset:
        lsl.w   #4,d1
        move.w  (a0)+,d2
        lsl.w   #1,d2
        add.w   d2,d1
        add.w   d0,d1
        lea     group_banks.l,a1
        move.w  (a0)+,(a1,d1.w)
        move.l  a0,script_cursor.l
        rts
.extra:
        move.w  (a0)+,d1
        lsl.w   #4,d1
        move.w  (a0)+,d2
        lsl.w   #1,d2
        add.w   d2,d1
        lea     extra_bank.l,a1
        move.w  (a0)+,(a1,d1.w)
        move.l  a0,script_cursor.l
        rts
