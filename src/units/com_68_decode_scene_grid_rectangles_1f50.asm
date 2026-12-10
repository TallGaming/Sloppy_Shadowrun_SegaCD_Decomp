; Shadowrun Sega CD -- decode scene rectangles into the RAM grid.
;
; COM_68.P [0x1F50,0x1FAE), 94 bytes. The matched scene-stream path calls
; the main entry at +0x1F50. A mapped branch at +0x1F4E enters +0x1F5C;
; that labeled entry expects D0 to contain the resolved resource address.
; The routine writes the game grid in RAM and does not access VDP registers.
; Resource and grid bounds and runtime behavior remain unproven.

        org     $00ff1f50

scene_resource_base           equ     $00210000
grid_width                    equ     $0021aba2
grid_base_pointer             equ     $00ffcfb6

com_68_decode_scene_grid_rectangles_1f50:
        ; Resolve the resource address from the scene-relative offset.
        andi.l  #$ffff,d0
        addi.l  #scene_resource_base,d0
com_68_decode_scene_grid_rectangles_1f50_resolved_entry:
        movea.l d0,a1
        move.w  grid_width.l,d1
        lsl.w   #1,d1
.next_rectangle:
        ; Read the grid coordinate; $FF ends the rectangle list.
        clr.w   d2
        move.b  (a1)+,d2
        cmpi.b  #$ff,d2
        beq.b   .finish
        clr.w   d3
        move.b  (a1)+,d3
        mulu.w  d1,d3
        lsl.w   #1,d2
        add.w   d2,d3
        andi.l  #$ffff,d3
        add.l   grid_base_pointer.l,d3
        movea.l d3,a2
        move.w  (a1)+,d2
        move.w  d2,d3
        lsr.w   #8,d2
        andi.w  #$ff,d3
        move.w  (a1)+,d0
.fill_row:
        move.w  d2,d6
        movem.l a2,-(a7)
.fill_word:
        move.w  d0,(a2)+
        dbra    d6,.fill_word
        movem.l (a7)+,a2
        adda.w  d1,a2
        dbra    d3,.fill_row
        bra.b   .next_rectangle
.finish:
        rts

com_68_decode_scene_grid_rectangles_1f50_end:
        ifne    com_68_decode_scene_grid_rectangles_1f50_end-$00ff1fae
        fail    "com_68_decode_scene_grid_rectangles_1f50 size changed"
        endif
