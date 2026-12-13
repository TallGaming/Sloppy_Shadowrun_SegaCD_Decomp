; Initialize the scene group and follow the repeat offset if its visit bit was set.
; COM_42.P +$1F44

        org     $00ff1f44

script_cursor           equ     $ffba0c
group_id                equ     $ffb232
settings                equ     $ffc490
group_values            equ     $ffc3be
value_a                 equ     $ffc3b8
value_b                 equ     $ffc3ba
value_c                 equ     $ffc3bc
reset_scene_tasks       equ     $ff3592
visits                  equ     $ffb26e

enter_scene_group_com42:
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
