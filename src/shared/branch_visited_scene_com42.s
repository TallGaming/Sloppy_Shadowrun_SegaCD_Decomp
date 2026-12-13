; Set six scene parameters and use the final offset only for a repeat visit.
; COM_42.P +$2304

        org     $00ff2304

script_cursor           equ     $ffba0c
parameter_a             equ     $ffc48e
parameter_b             equ     $ffc494
parameter_c             equ     $ffc496
parameter_d             equ     $ffc498
parameter_e             equ     $ffc49a
parameter_f             equ     $ffc49c
visited                 equ     $ffb230
scene_index             equ     $ffb222

branch_visited_scene_com42:
        move.w  d0,parameter_a.l
        movea.l script_cursor.l,a0
        move.w  (a0)+,parameter_b.l
        move.w  (a0)+,parameter_c.l
        move.w  (a0)+,parameter_d.l
        move.w  (a0)+,parameter_e.l
        move.w  (a0)+,parameter_f.l
        move.w  visited.l,d0
        move.w  scene_index.l,d1
        bset    d1,d0
        beq.b   .first_visit
        move.w  (a0),d0
        andi.l  #$ffff,d0
        addi.l  #$210000,d0
        move.l  d0,script_cursor.l
        rts
.first_visit:
        move.w  d0,visited.l
        addq.l  #2,a0
        move.l  a0,script_cursor.l
        rts
