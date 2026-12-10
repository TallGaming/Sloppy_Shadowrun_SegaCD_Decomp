; Shadowrun Sega CD -- COM_50.P prepare scene resource buffers and cached IDs
;
; Canonical [0x81CC,0x8234), 104 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x83EE enter this routine.
; The layout and game-record or grid data match the maintained prepare_scene_resources path.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff81cc

scene_buffer_a          equ     $000a0000
scene_buffer_b          equ     $0009b000
scene_workspace         equ     $00220000
scene_grid_buffer       equ     $0021b000
cached_resource_a       equ     $0021ada6
cached_resource_b       equ     $0021ada8

com_50_prepare_scene_resources_81cc:
        movea.l d0,a3
        move.w  (a3)+,d0
        move.w  #2,d1
        lea     scene_buffer_a.l,a1
        bsr.w   com_50_prepare_scene_resources_81cc-$5356
        move.w  (a3)+,d0
        beq.b   .upload_buffers
        move.w  #2,d1
        lea     scene_buffer_b.l,a1
        bsr.w   com_50_prepare_scene_resources_81cc-$5356

.upload_buffers:
        move.w  #0,d0
        move.w  #$2000,d1
        lea     scene_workspace.l,a1
        bsr.w   com_50_prepare_scene_resources_81cc-$5202
        move.w  #$4000,d0
        move.w  #$0800,d1
        lea     scene_grid_buffer.l,a1
        bsr.w   com_50_prepare_scene_resources_81cc-$5202
        move.w  (a3)+,d0
        movem.l a3,-(a7)
        bsr.w   com_50_prepare_scene_resources_81cc+$8d2
        movem.l (a7)+,a3
        move.w  #$ffff,cached_resource_a.l
        move.w  #$ffff,cached_resource_b.l
        rts

com_50_prepare_scene_resources_81cc_end:
        ifne    com_50_prepare_scene_resources_81cc_end-com_50_prepare_scene_resources_81cc-$68
        fail    "scene resource setup size changed"
        endif
