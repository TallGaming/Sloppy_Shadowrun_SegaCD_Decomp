; Search a bounded record grid for COM_23 and COM_24.
; COM_23.P [0x5778,0x5862); 234 bytes in 2 overlays.
; A2 points to the current cell; D2/D3 are X/Y and D4 is row stride.
; A3 receives coordinate pairs; D6/D7 are the right/bottom bounds.
; D1 is set when the target is found. The COM_42 equivalent is matched.
; Recursion depth, grid bounds and output capacity remain unproven.

        org     $00ff5778

area_left                      equ     $00ffc37a
area_top                       equ     $00ffc37c
target_x                       equ     $00ffc3e6
target_y                       equ     $00ffc3e7
direction_order                equ     $00ffc3e8

search_record_grid_path_com23:
        ; Mark the cell, append its coordinates and test the target.
        move.b    #$1,$1(a2)
        move.b    d2,(a3)+
        move.b    d3,(a3)+
        lea.l     direction_order.l,a4
        cmp.b     target_x.l,d2
        bne.b     search_record_grid_path_com23_next_direction
        cmp.b     target_y.l,d3
        bne.b     search_record_grid_path_com23_next_direction
        move.w    #$1,d1
search_record_grid_path_com23_next_direction:
        ; Dispatch the next direction from the prepared order.
        move.b    (a4),d0
        beq.b     search_record_grid_path_com23_step_right
        cmpi.b    #$1,d0
        beq.b     search_record_grid_path_com23_step_down
        cmpi.b    #$2,d0
        beq.b     search_record_grid_path_com23_step_left
        cmpi.b    #$3,d0
        beq.b     search_record_grid_path_com23_step_up
        bra.w     search_record_grid_path_com23_path_exhausted
search_record_grid_path_com23_step_right:
        ; Check the right neighbor before recursion.
        tst.w     d1
        bne.w     search_record_grid_path_com23_return
        cmp.w     d6,d2
        bcc.b     search_record_grid_path_com23_advance_after_right
        tst.b     $3(a2)
        bne.b     search_record_grid_path_com23_advance_after_right
        movem.l   d2-d4/a2/a4,-(a7)
        addq.l    #$2,a2
        addq.w    #$1,d2
        bsr.b     search_record_grid_path_com23
        movem.l   (a7)+,d2-d4/a2/a4
search_record_grid_path_com23_advance_after_right:
        bra.w     search_record_grid_path_com23_advance_direction
search_record_grid_path_com23_step_down:
        ; Check the lower neighbor before recursion.
        tst.w     d1
        bne.w     search_record_grid_path_com23_return
        cmp.w     d7,d3
        bcc.b     search_record_grid_path_com23_advance_after_down
        tst.b     $1(a2,d4.w)
        bne.b     search_record_grid_path_com23_advance_after_down
        movem.l   d2-d4/a2/a4,-(a7)
        adda.w    d4,a2
        addq.w    #$1,d3
        bsr.b     search_record_grid_path_com23
        movem.l   (a7)+,d2-d4/a2/a4
search_record_grid_path_com23_advance_after_down:
        bra.w     search_record_grid_path_com23_advance_direction
search_record_grid_path_com23_step_left:
        ; Check the left neighbor before recursion.
        tst.w     d1
        bne.w     search_record_grid_path_com23_return
        cmp.w     area_left.l,d2
        beq.b     search_record_grid_path_com23_advance_after_left
        tst.b     -$1(a2)
        bne.b     search_record_grid_path_com23_advance_after_left
        movem.l   d2-d4/a2/a4,-(a7)
        subq.l    #$2,a2
        subq.w    #$1,d2
        bsr.w     search_record_grid_path_com23
        movem.l   (a7)+,d2-d4/a2/a4
search_record_grid_path_com23_advance_after_left:
        bra.w     search_record_grid_path_com23_advance_direction
search_record_grid_path_com23_step_up:
        ; Check the upper neighbor before recursion.
        tst.w     d1
        bne.w     search_record_grid_path_com23_return
        cmp.w     area_top.l,d3
        beq.b     search_record_grid_path_com23_advance_after_up
        move.w    d4,d5
        neg.w     d5
        tst.b     $1(a2,d5.w)
        bne.b     search_record_grid_path_com23_advance_after_up
        movem.l   d2-d4/a2/a4,-(a7)
        suba.w    d4,a2
        subq.w    #$1,d3
        bsr.w     search_record_grid_path_com23
        movem.l   (a7)+,d2-d4/a2/a4
search_record_grid_path_com23_advance_after_up:
        bra.w     search_record_grid_path_com23_advance_direction
search_record_grid_path_com23_advance_direction:
        ; Try the next direction unless a recursive call found the target.
        addq.l    #$1,a4
        tst.w     d1
        bne.b     search_record_grid_path_com23_return
        bra.w     search_record_grid_path_com23_next_direction
search_record_grid_path_com23_path_exhausted:
        ; Remove this coordinate pair if the search did not find a path.
        tst.w     d1
        bne.b     search_record_grid_path_com23_return
        subq.l    #$2,a3
        rts
search_record_grid_path_com23_return:
        rts

search_record_grid_path_com23_end:
        ifne    search_record_grid_path_com23_end-search_record_grid_path_com23-$ea
        fail    "search_record_grid_path_com23 size changed"
        endif
