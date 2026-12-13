; Load four scene parameters and branch if the current scene bit was already set.
; SRUN_M.PRG +$2712

        org     $00ff2712

script_cursor           equ     $ffc40c
parameter_a             equ     $ffce16
parameter_b             equ     $ffce1c
parameter_c             equ     $ffce1e
parameter_d             equ     $ffce20
scene_state             equ     $ffcdb4
visited                 equ     $ffbd32
scene_index             equ     $ffbd22

branch_on_visited_scene:
        move.w  d0,parameter_a.l
        movea.l script_cursor.l,a0
        move.w  (a0)+,parameter_b.l
        move.w  (a0)+,parameter_c.l
        move.w  (a0)+,parameter_d.l
        clr.l   scene_state.l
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
