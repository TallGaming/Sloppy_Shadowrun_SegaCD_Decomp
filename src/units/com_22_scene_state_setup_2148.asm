; Shadowrun Sega CD -- COM_22.P scene-state setup at +0x2148
;
; Canonical [0x2148,0x229E), 342 bytes; main-CPU base $FF0000.
; The matched scene-descriptor loader calls this routine at +0x8284.
; It initializes scene-state words and work-buffer pointers from the
; current scene configuration and grid coordinates. It calls the existing
; overlay helper, then continues in the existing scene setup path.
; Field, buffer and helper bounds and runtime behavior remain unproven.

        org     $00ff2148

scene_grid_origin_x            equ     $0021ab9e
scene_grid_origin_y            equ     $0021aba0
scene_grid_stride              equ     $0021aba2
scene_state_aba4               equ     $0021aba4
scene_state_aba6               equ     $0021aba6
scene_state_aba8               equ     $0021aba8
scene_state_abaa               equ     $0021abaa
scene_state_abac               equ     $0021abac
scene_state_abc8               equ     $0021abc8
scene_state_abca               equ     $0021abca
scene_state_abd0               equ     $0021abd0
scene_state_abd2               equ     $0021abd2
scene_state_ad96               equ     $0021ad96
scene_state_ad98               equ     $0021ad98
scene_state_ad9a               equ     $0021ad9a
scene_state_ad9c               equ     $0021ad9c
scene_state_ad9e               equ     $0021ad9e
scene_state_ada0               equ     $0021ada0
scene_state_ada2               equ     $0021ada2
scene_state_ada4               equ     $0021ada4
scene_buffer_a                 equ     $00224000
scene_buffer_a_data            equ     $00224010
scene_buffer_b                 equ     $0022c000
continue_scene_setup           equ     $00ff2f94
overlay_scene_helper           equ     $00ffa728
overlay_scene_mode             equ     $00ffbd08
overlay_scene_type             equ     $00ffbd22
scene_configuration            equ     $00ffc012
scene_flags_e0                 equ     $00ffc3e0
scene_flags_eb                 equ     $00ffc3eb
scene_state_44a                equ     $00ffc44a
scene_state_44c                equ     $00ffc44c
scene_state_44e                equ     $00ffc44e
scene_state_49c                equ     $00ffc49c
scene_state_49e                equ     $00ffc49e
scene_buffer_pointer_a         equ     $00ffcfb0
scene_buffer_pointer_b         equ     $00ffcfb4

com_22_scene_state_setup_2148:
        ; Read the scene configuration.
        move.w    scene_configuration.l,d0
        lsl.w     #$1,d0
        lea.l     scene_buffer_b.l,a1
        clr.l     d1
        move.w    (a1,d0.w),d1
        addi.l    #scene_buffer_b,d1
        addq.l    #$4,d1
        move.l    d1,scene_buffer_pointer_b.l
        lea.l     scene_buffer_a.l,a1
        clr.l     d1
        move.w    (a1,d0.w),d1
        addi.l    #scene_buffer_a_data,d1
        ; Publish the scene buffer pointer.
        move.l    d1,scene_buffer_pointer_a.l
        subi.l    #$10,d1
        movea.l   d1,a1
        move.w    (a1)+,scene_grid_stride.l
        move.w    (a1)+,scene_state_aba4.l
        move.w    (a1)+,scene_state_ad9e.l
        move.w    (a1)+,scene_state_ada2.l
        move.w    (a1)+,scene_state_ada0.l
        move.w    (a1)+,scene_state_ada4.l
        move.w    scene_state_ad9e.l,d0
        lsl.w     #$4,d0
        move.w    d0,scene_state_ad96.l
        move.w    scene_state_ada2.l,d0
        lsl.w     #$4,d0
        move.w    d0,scene_state_ad9a.l
        move.w    scene_state_ada0.l,d0
        subi.w    #$14,d0
        lsl.w     #$4,d0
        move.w    d0,scene_state_ad98.l
        move.w    scene_state_ada4.l,d0
        subi.w    #$e,d0
        lsl.w     #$4,d0
        move.w    d0,scene_state_ad9c.l
        clr.w     scene_state_abaa.l
        ; Clear scene-state fields.
        clr.w     scene_state_abac.l
        clr.w     scene_state_abd0.l
        clr.w     scene_state_abd2.l
        andi.b    #$fc,scene_flags_eb.l
        andi.b    #$ef,scene_flags_e0.l
        clr.w     scene_state_44a.l
        move.w    scene_grid_origin_x.l,d0
        lsl.w     #$4,d0
        move.w    d0,scene_state_aba6.l
        neg.w     d0
        move.w    d0,scene_state_49e.l
        move.w    scene_grid_origin_y.l,d0
        lsl.w     #$4,d0
        move.w    d0,scene_state_44e.l
        move.w    d0,scene_state_aba8.l
        move.w    scene_grid_origin_x.l,d0
        lsl.w     #$1,d0
        andi.w    #$3f,d0
        move.w    d0,scene_state_abc8.l
        move.w    scene_grid_origin_y.l,d0
        lsl.w     #$1,d0
        andi.w    #$1f,d0
        move.w    d0,scene_state_abca.l
        ; Check the conditional scene state.
        cmpi.w    #$4,overlay_scene_type.l
        bne.b     com_22_scene_state_setup_2148_apply_scene_state
        tst.w     overlay_scene_mode.l
        bne.b     com_22_scene_state_setup_2148_apply_scene_state
        move.w    scene_state_49e.l,scene_state_49c.l
        move.w    scene_state_44e.l,scene_state_44c.l
com_22_scene_state_setup_2148_apply_scene_state:
        ; Call the overlay helper and continue setup.
        jsr       overlay_scene_helper.l
        move.w    #$8b00,d0
        bra.w     continue_scene_setup

com_22_scene_state_setup_2148_end:
        ifne    com_22_scene_state_setup_2148_end-$00ff229e
        fail    "COM_22.P scene-state setup size changed"
        endif
