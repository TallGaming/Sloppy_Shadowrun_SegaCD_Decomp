; Shadowrun Sega CD -- Calculate a scene-grid cell address.
;
; Reference COM_23.P [0x46D2,0x46F0), 30 bytes in two game images.
; Both occurrences have mapped direct callers. Named selected-record,
; action and grid fields support the game-code provenance.
; Relative helper targets are mapped in both occurrences.
; Record, table and buffer bounds and runtime behavior remain unproven.

        org     $00ff46d2

grid_width                     equ     $00ffc2f4
scene_grid_base                equ     $00ffc748

calculate_scene_grid_cell_address_com23_46d2:
        ; Calculate a scene-grid cell address.
        move.w    grid_width.l,d2
        lsl.w     #$1,d2
        mulu.w    d2,d1
        lsl.w     #$1,d0
        andi.l    #$ffff,d0
        add.l     d1,d0
        movea.l   scene_grid_base.l,a1
        adda.l    d0,a1
        rts

calculate_scene_grid_cell_address_com23_46d2_end:
        ifne    calculate_scene_grid_cell_address_com23_46d2_end-$00ff46f0
        fail    "calculate_scene_grid_cell_address_com23_46d2 size changed"
        endif
