; Shadowrun Sega CD -- build four cells along the selected grid direction
;
; COM_10.P [0x8D32,0x8DA4); 114 bytes in 31 COM overlays.
; Input: $FFBFE4/$FFBFE5 are the initial byte coordinates; $FFC01E selects
; the direction. Output: $21AD74/$21AD75 hold the initial coordinates and
; $21AD76..$21AD7D hold four coordinate pairs. Each step calls the separate
; blocker test at entry-$AE. If carry is set, that output pair is moved back
; one step; the running D0/D1 coordinates still advance on the next iteration.
; D0-D3, D6, A1 and condition codes change; the blocker preserves those
; registers across its call. No VDP register is accessed directly here.
;
        org     $00ff8d32

grid_start_x            equ     $00ffbfe4
grid_start_y            equ     $00ffbfe5
direction_selector      equ     $00ffc01e
cell_list_origin        equ     $0021ad74
cell_list_origin_y      equ     $0021ad75
cell_list_first         equ     $0021ad76

build_directional_cell_list:
        move.b  grid_start_x.l,d0
        move.b  grid_start_y.l,d1
        move.b  d0,cell_list_origin.l
        move.b  d1,cell_list_origin_y.l
        move.b  #$ff,d2
        move.b  #0,d3
        move.w  #3,d6
        lea     cell_list_first.l,a1

        ; Select a signed unit step from the direction byte.
        cmpi.b  #0,direction_selector.l
        beq.b   .next_cell
        move.b  #1,d2
        cmpi.b  #4,direction_selector.l
        beq.b   .next_cell
        clr.b   d2
        move.b  #$ff,d3
        cmpi.b  #2,direction_selector.l
        beq.b   .next_cell
        move.b  #1,d3

.next_cell:
        add.b   d2,d0
        add.b   d3,d1
        move.b  d0,(a1)+
        move.b  d1,(a1)+
        bsr.w   build_directional_cell_list-$ae
        bcc.b   .continue
        sub.b   d2,-2(a1)
        sub.b   d3,-1(a1)
.continue:
        dbra    d6,.next_cell
        rts

build_directional_cell_list_end:
        ifne    build_directional_cell_list_end-build_directional_cell_list-$72
        fail    "directional cell list size changed"
        endif
