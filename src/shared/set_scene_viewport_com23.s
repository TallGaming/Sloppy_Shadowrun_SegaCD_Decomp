; Configure a 20 by 14 cell view and center it on the scene position when requested.
; COM_23.P +$2662

        org     $00ff2662

script_cursor           equ     $ffb90c
map_width               equ     $ffc2f4
map_height              equ     $ffc2f6
column                  equ     $ffc2f0
row                     equ     $ffc2f2
scene_x                 equ     $ffc5ee
scene_y                 equ     $ffc5ef
delta_x                 equ     $ffc2fc
delta_y                 equ     $ffc2fe
step_x                  equ     $ffc5f8
step_y                  equ     $ffc5fa
limit_x                 equ     $ffc5fc
limit_y                 equ     $ffc5fe
scroll_flags            equ     $ffb8eb
scene_flags             equ     $ffb8e0
scene_phase             equ     $ffb94a
pixel_x                 equ     $ffc2f8
pixel_y                 equ     $ffc2fa
scroll_x                equ     $ffb99e
scroll_y                equ     $ffb94e
tile_column             equ     $ffc31c
tile_row                equ     $ffc31e
prepare_view            equ     $ff5cfe
queue_word              equ     $ff36da
first_map               equ     $ffc748
second_map              equ     $ffc74c

set_scene_viewport_com23:
        move.l  #$224000,first_map.l
        move.l  #$22c000,second_map.l
        movea.l script_cursor.l,a0
        tst.w   d0
        bne.b   .dimensions
        addq.l  #6,a0
        bra.b   .origin
.dimensions:
        move.w  d0,map_width.l
        move.w  (a0)+,map_height.l
        move.w  (a0)+,column.l
        move.w  (a0)+,row.l
.origin:
        cmpi.w  #$ffff,column.l
        bne.b   .limits
        clr.w   d0
        move.b  scene_x.l,d0
        subi.w  #10,d0
        bpl.b   .store_x
        clr.w   d0
.store_x:
        move.w  d0,column.l
        clr.w   d0
        move.b  scene_y.l,d0
        subq.w  #6,d0
        bpl.b   .store_y
        clr.w   d0
.store_y:
        move.w  d0,row.l

; Convert the remaining distance to pixels at 16 pixels per cell.
.limits:
        move.l  a0,script_cursor.l
        clr.w   delta_x.l
        clr.w   delta_y.l
        clr.w   step_x.l
        clr.w   step_y.l
        move.w  map_width.l,d0
        subi.w  #20,d0
        lsl.w   #4,d0
        move.w  d0,limit_x.l
        move.w  map_height.l,d0
        subi.w  #14,d0
        lsl.w   #4,d0
        move.w  d0,limit_y.l
        andi.b  #$fc,scroll_flags.l
        andi.b  #$ef,scene_flags.l
        clr.w   scene_phase.l
        move.w  column.l,d0
        lsl.w   #4,d0
        move.w  d0,pixel_x.l
        neg.w   d0
        move.w  d0,scroll_x.l
        move.w  row.l,d0
        lsl.w   #4,d0
        move.w  d0,scroll_y.l
        move.w  d0,pixel_y.l

; Wrap the doubled origin within the 64 by 32 tile window.
        move.w  column.l,d0
        lsl.w   #1,d0
        andi.w  #$3f,d0
        move.w  d0,tile_column.l
        move.w  row.l,d0
        lsl.w   #1,d0
        andi.w  #$1f,d0
        move.w  d0,tile_row.l
        bsr.w   prepare_view
        move.w  #$8b00,d0
        bra.w   queue_word
