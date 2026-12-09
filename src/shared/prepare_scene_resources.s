; Shadowrun Sega CD -- prepare scene resource buffers and cached IDs
;
; COM_10.P [0x817C,0x81E4); 104 bytes in 30 COM overlays. Its exclusive
; end is the start of the separately matched load_scene_descriptor.
; Input: D0.L points to a three-word descriptor. The first word and optional
; second word select resource loads to $0A0000 and $09B000. The preserved
; helper at entry-$51B2 transfers from $220000/$21B000 to VDP VRAM
; destinations $0000/$4000, with word counts $2000/$0800.
; The third word is passed to the separate helper at entry+$8D2. Finally,
; cached resource IDs $21ADA6/$21ADA8 are set to $FFFF; the adjacent scene
; descriptor routine uses these same caches. The load helper is entry-$5306.
; A3 advances through the descriptor and is saved around the last call.
; D0, D1, A1, A3 and condition codes may change; other helper effects are
; not established. This routine does not directly access VDP registers.
;
        org     $00ff817c

scene_buffer_a          equ     $000a0000
scene_buffer_b          equ     $0009b000
scene_workspace         equ     $00220000
scene_grid_buffer       equ     $0021b000
cached_resource_a       equ     $0021ada6
cached_resource_b       equ     $0021ada8

prepare_scene_resources:
        movea.l d0,a3
        move.w  (a3)+,d0
        move.w  #2,d1
        lea     scene_buffer_a.l,a1
        bsr.w   prepare_scene_resources-$5306
        move.w  (a3)+,d0
        beq.b   .upload_buffers
        move.w  #2,d1
        lea     scene_buffer_b.l,a1
        bsr.w   prepare_scene_resources-$5306

.upload_buffers:
        move.w  #0,d0
        move.w  #$2000,d1
        lea     scene_workspace.l,a1
        bsr.w   prepare_scene_resources-$51b2
        move.w  #$4000,d0
        move.w  #$0800,d1
        lea     scene_grid_buffer.l,a1
        bsr.w   prepare_scene_resources-$51b2
        move.w  (a3)+,d0
        movem.l a3,-(a7)
        bsr.w   prepare_scene_resources+$8d2
        movem.l (a7)+,a3
        move.w  #$ffff,cached_resource_a.l
        move.w  #$ffff,cached_resource_b.l
        rts

prepare_scene_resources_end:
        ifne    prepare_scene_resources_end-prepare_scene_resources-$68
        fail    "scene resource setup size changed"
        endif
