; Bind the paired scene grids and derive camera bounds from the first grid header.
; SRUN_M.PRG +$284A

        org     $00ff284a

scene_id                equ     $ffc012
second_grid             equ     $ffcfb4
first_grid              equ     $ffcfb0
width                   equ     $21aba2
height                  equ     $21aba4
left                    equ     $21ad9e
top                     equ     $21ada2
right                   equ     $21ada0
bottom                  equ     $21ada4
min_x                   equ     $21ad96
min_y                   equ     $21ad9a
max_x                   equ     $21ad98
max_y                   equ     $21ad9c
delta_x                 equ     $21abaa
delta_y                 equ     $21abac
step_x                  equ     $21abd0
step_y                  equ     $21abd2
scroll_flags            equ     $ffc3eb
scene_flags             equ     $ffc3e0
phase                   equ     $ffc44a
column                  equ     $21ab9e
row                     equ     $21aba0
pixel_x                 equ     $21aba6
pixel_y                 equ     $21aba8
scroll_x                equ     $ffc49e
scroll_y                equ     $ffc44e
tile_x                  equ     $21abc8
tile_y                  equ     $21abca
scene_number            equ     $ffbd22
mode_argument           equ     $ffbd08
saved_x                 equ     $ffc49c
saved_y                 equ     $ffc44c
scene_hook              equ     $ff5184
queue_word              equ     $ff58ea

srun_m_bind_scene_grids_284a:
        move.w  scene_id.l,d0
        lsl.w   #1,d0
        lea     $22c000.l,a1
        clr.l   d1
        move.w  (a1,d0.w),d1
        addi.l  #$22c000,d1
        addq.l  #4,d1
        move.l  d1,second_grid.l
        lea     $224000.l,a1
        clr.l   d1
        move.w  (a1,d0.w),d1
        addi.l  #$224010,d1
        move.l  d1,first_grid.l
        subi.l  #16,d1
        movea.l d1,a1
        move.w  (a1)+,width.l
        move.w  (a1)+,height.l
        move.w  (a1)+,left.l
        move.w  (a1)+,top.l
        move.w  (a1)+,right.l
        move.w  (a1)+,bottom.l

; The view covers 20 by 14 cells. Convert bounds to pixel units.
        move.w  left.l,d0
        lsl.w   #4,d0
        move.w  d0,min_x.l
        move.w  top.l,d0
        lsl.w   #4,d0
        move.w  d0,min_y.l
        move.w  right.l,d0
        subi.w  #20,d0
        lsl.w   #4,d0
        move.w  d0,max_x.l
        move.w  bottom.l,d0
        subi.w  #14,d0
        lsl.w   #4,d0
        move.w  d0,max_y.l
        clr.w   delta_x.l
        clr.w   delta_y.l
        clr.w   step_x.l
        clr.w   step_y.l
        andi.b  #$fc,scroll_flags.l
        andi.b  #$ef,scene_flags.l
        clr.w   phase.l
        move.w  column.l,d0
        lsl.w   #4,d0
        move.w  d0,pixel_x.l
        neg.w   d0
        move.w  d0,scroll_x.l
        move.w  row.l,d0
        lsl.w   #4,d0
        move.w  d0,scroll_y.l
        move.w  d0,pixel_y.l
        move.w  column.l,d0
        lsl.w   #1,d0
        andi.w  #$3f,d0
        move.w  d0,tile_x.l
        move.w  row.l,d0
        lsl.w   #1,d0
        andi.w  #$1f,d0
        move.w  d0,tile_y.l

; In scene four, copy the scroll values if the mode argument is zero.
        cmpi.w  #4,scene_number.l
        bne.b   .finish
        tst.w   mode_argument.l
        bne.b   .finish
        move.w  scroll_x.l,saved_x.l
        move.w  scroll_y.l,saved_y.l
.finish:
        jsr     scene_hook.l
        move.w  #$8b00,d0
        bra.w   queue_word
