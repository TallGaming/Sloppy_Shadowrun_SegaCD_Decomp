; Script slot $38 selects this scene initializer through entry 1 of the actor table.
; COM_50.P +$8370

        org     $00ff8370

actor_pool              equ     $00ffd000
clear_record            equ     $00ff3cf8
scene_callback          equ     $00ff8426
slot_count              equ     $00ffcfd2
slot_list               equ     $00ffbff6
scene_slots             equ     $0021adaa
class_two_value         equ     $00ffa99e
scene_selection         equ     $00ffc016
prepare_resources       equ     $00ff81cc
load_descriptor         equ     $00ff8234
assign_cells            equ     $00ff87ee
scene_state             equ     $00ffce6e
grid_state              equ     $00ffcf62
scene_step              equ     $00ffcff6
script_wait             equ     $00ffc414

com_50_start_scene_actor_8370:
        lea     actor_pool.l,a0
        bsr.w   clear_record
        move.l  #scene_callback,2(a0)
        move.w  #$c000,0(a0)
        move.b  #1,$47(a0)
        clr.w   slot_count.l
        clr.l   slot_list.l
        clr.l   (slot_list+4).l
        clr.l   scene_slots.l
        clr.l   (scene_slots+4).l
        clr.w   class_two_value.l

; The high word locates the descriptor table. A low word of $FFFF
; requests the saved scene selection instead of a new pair of bytes.
        move.l  d0,d1
        swap    d0
        andi.l  #$ffff,d0
        addi.l  #$210000,d0
        cmpi.w  #$ffff,d1
        bne.b   .select
        move.w  scene_selection.l,d1
.select:
        move.w  d1,d2
        andi.w  #$ff00,d2
        lsr.w   #8,d2
        move.b  d2,scene_selection.l
        lsl.w   #3,d2
        andi.l  #$ff,d2
        add.l   d2,d0
        andi.w  #$ff,d1

; Restore the low byte in D0 for the second call.
        movem.l d1/a0,-(a7)
        bsr.w   prepare_resources
        movem.l (a7)+,d0/a0
        movem.l a0,-(a7)
        bsr.w   load_descriptor
        movem.l (a7)+,a0
        clr.w   scene_state.l
        clr.w   grid_state.l
        bsr.w   assign_cells
        move.l  #$20000,scene_step.l
        move.w  #$ffff,script_wait.l
        rts
