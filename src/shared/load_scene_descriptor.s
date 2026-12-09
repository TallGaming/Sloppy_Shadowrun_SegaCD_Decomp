; Shadowrun Sega CD -- load a scene descriptor and its selected resources
;
; COM_10.P [0x81E4,0x8320), 316 bytes, in 30 COM overlays.
; Input: D0.W is the index of a 20-byte record at the $FFCEA6 pointer.
; Output: publishes the record fields and invokes the resource/state helpers
; below. A3 advances through the record; D0, D1 and A1 are used as arguments.
; A7 is balanced. A3 or D0 is saved only around the calls shown; other register
; preservation and helper side effects are not established by this unit.
; This unit directly accesses $FFC013-$FFC01E, $FFC3D2, $FFC40C, $FFCEA6,
; $FFCFD8, $FFBFE4, $21AB9E/$21ABA0 and $21ADA6/$21ADA8. It does not
; directly access a VDP register. External calls retain these relative targets:
; entry-$536E, -$609C, -$5524, -$62EA, +$086A, +$0E20 and +$0DE2.
; The two absolute calls use $FF0224. Helper-internal data may vary by overlay.

        org     $00ff81e4

scene_index             equ     $00ffc017
scene_descriptor_base   equ     $00ffcea6
scene_mode              equ     $00ffc013
scene_flags             equ     $00ffc01e
override_x              equ     $00ffc014
override_y              equ     $00ffc015
override_active         equ     $00ffcfd8
grid_origin_x           equ     $0021ab9e
grid_origin_y           equ     $0021aba0
scene_parameter         equ     $00ffbfe4
cached_resource_a       equ     $0021ada6
cached_resource_b       equ     $0021ada8
optional_scene_pointer  equ     $00ffc40c
active_scene_setting    equ     $00ffc3d2
service_tick            equ     $00ff0224

load_scene_descriptor:
        move.b  d0,scene_index.l
        mulu.w  #$0014,d0
        movea.l scene_descriptor_base.l,a3
        adda.l  d0,a3
        move.b  (a3)+,scene_mode.l
        tst.w   override_active.l
        beq.b   .record_coordinates

        ; The override supplies coordinates and skips five record bytes.
        addq.l  #5,a3
        clr.w   d0
        move.b  override_x.l,d0
        move.w  d0,grid_origin_x.l
        move.b  override_y.l,d0
        move.w  d0,grid_origin_y.l
        bra.b   .first_resource

.record_coordinates:
        move.b  (a3)+,scene_flags.l
        clr.w   d0
        move.b  (a3)+,d0
        move.w  d0,grid_origin_x.l
        move.b  (a3)+,d0
        move.w  d0,grid_origin_y.l
        move.w  (a3)+,scene_parameter.l

        ; Reload each resource only when its nonzero ID changed.
.first_resource:
        move.w  (a3)+,d0
        beq.b   .second_resource
        cmp.w   cached_resource_a.l,d0
        beq.b   .second_resource
        move.w  d0,cached_resource_a.l
        move.w  #2,d1
        lea     $000b0000.l,a1
        bsr.w   load_scene_descriptor-$536e
.second_resource:
        move.w  (a3)+,d0
        beq.b   .configure_scene
        cmp.w   cached_resource_b.l,d0
        beq.b   .configure_scene
        move.w  d0,cached_resource_b.l
        move.w  #2,d1
        lea     $0003c800.l,a1
        bsr.w   load_scene_descriptor-$536e

.configure_scene:
        movem.l a3,-(a7)
        bsr.w   load_scene_descriptor-$609c
        movem.l (a7)+,a3
        move.b  (a3)+,d1
        clr.b   d0
        bsr.w   load_scene_descriptor-$5524
        move.b  (a3)+,d1
        move.b  #1,d0
        bsr.w   load_scene_descriptor-$5524
        move.b  #1,d1
        move.b  #2,d0
        bsr.w   load_scene_descriptor-$5524

        ; Preserve the optional resource ID while resolving the next offset.
        move.w  (a3)+,d0
        movem.l d0,-(a7)
        move.w  (a3)+,d0
        andi.l  #$0000ffff,d0
        addi.l  #$00210000,d0
        movea.l d0,a1
        movem.l a3,-(a7)
        bsr.w   load_scene_descriptor-$62ea
        movem.l (a7)+,a3
        movem.l (a7)+,d0
        tst.w   d0
        beq.b   .optional_pointer
        movem.l a3,-(a7)
        bsr.w   load_scene_descriptor+$086a
        movem.l (a7)+,a3

.optional_pointer:
        move.w  (a3)+,d0
        tst.w   d0
        beq.b   .scene_setting
        andi.l  #$0000ffff,d0
        addi.l  #$00210000,d0
        move.l  d0,optional_scene_pointer.l

        ; Apply the last byte only when it differs from the active setting.
.scene_setting:
        move.b  (a3)+,d0
        cmp.b   active_scene_setting.l,d0
        beq.b   .done
        movem.l d0,-(a7)
        bsr.w   load_scene_descriptor+$0e20
        jsr     service_tick.l
        jsr     service_tick.l
        movem.l (a7)+,d0
        bsr.w   load_scene_descriptor+$0de2
.done:
        rts

load_scene_descriptor_end:
        ifne    load_scene_descriptor_end-load_scene_descriptor-$13c
        fail    "scene descriptor size changed"
        endif
