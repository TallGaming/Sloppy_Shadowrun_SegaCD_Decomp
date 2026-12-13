; Initialize the scene group and follow the repeat offset if its visit bit was set.
; COM_23.P +$1FB8

        org     $00ff1fb8

script_cursor           equ     $ffb90c
group_id                equ     $ffb232
settings                equ     $ffc390
group_values            equ     $ffc2be
value_a                 equ     $ffc2b8
value_b                 equ     $ffc2ba
value_c                 equ     $ffc2bc
reset_scene_tasks       equ     $ff2fe6
visits                  equ     $ffb29c

enter_scene_group_com23:
        move.w  d0,group_id.l
        movea.l script_cursor.l,a0
        lea     settings.l,a1
        move.w  (a0)+,(a1)+
        move.w  (a0)+,(a1)+
        move.w  (a0)+,d2
        move.l  a0,script_cursor.l
        movem.l d2,-(a7)
        lea     group_values.l,a1
        move.l  #0,(a1)+
        move.l  #0,(a1)+
        clr.w   value_a.l
        clr.w   value_b.l
        clr.w   value_c.l
        bsr.w   reset_scene_tasks
        movem.l (a7)+,d2
        move.w  group_id.l,d0
        move.w  visits.l,d1
        bset    d0,d1
        bne.b   .repeat
        move.w  d1,visits.l
        rts
.repeat:
        andi.l  #$ffff,d2
        addi.l  #$210000,d2
        move.l  d2,script_cursor.l
        rts
