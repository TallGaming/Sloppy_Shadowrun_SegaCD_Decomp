; Read the group settings and initialize two flag blocks on first entry.
; COM_10.P +$1CA2

        org     $00ff23a4

script_cursor           equ     $ffc40c
group_id                equ     $ffbd34
settings                equ     $ffce18
group_values            equ     $ffbfec
value_a                 equ     $ffbfe6
value_b                 equ     $ffbfe8
value_c                 equ     $ffbfea
scene_mode              equ     $ffc448
reset_scene_tasks       equ     $ff518a
visited_groups          equ     $ffbd9e
first_flags             equ     $ffbda6
second_flags            equ     $ffbe26

srun_m_enter_script_group_23a4:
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
        cmpi.w  #1,scene_mode.l
        bne.b   .test_group
        bsr.w   reset_scene_tasks
.test_group:
        movem.l (a7)+,d2
        move.w  group_id.l,d0
        move.w  visited_groups.l,d1
        bset    d0,d1
        bne.b   .repeat
        move.w  d1,visited_groups.l
        move.w  group_id.l,d0
        lsl.w   #3,d0
        lea     first_flags.l,a1
        adda.w  d0,a1
        clr.l   (a1)+
        clr.l   (a1)+
        lea     second_flags.l,a1
        adda.w  d0,a1
        clr.l   (a1)+
        clr.l   (a1)+
        rts

; The last operand is the Word RAM offset for a repeat visit.
.repeat:
        andi.l  #$ffff,d2
        addi.l  #$210000,d2
        move.l  d2,script_cursor.l
        rts
