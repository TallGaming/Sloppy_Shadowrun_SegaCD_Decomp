; Save the actor continuation and select a route from the state word.
; COM_11.P [$64be,$6534)  |  118 bytes  |  entry evidence +$a462

        org      $00ff64be

route_cells                    equ     $0021ab78
route_mode                     equ     $0021ac3c
release_actor_cell             equ     $00ff4e54
step_vertical                  equ     $00ff6534
step_horizontal                equ     $00ff6620
finish_state_route             equ     $00ff670c

select_actor_state_route_com11:
        ; A2 holds the actor task to restore after both movement axes finish.
        move.l   a2,$38(a0)
        move.w   d0,$1e(a0)
        lsl.w    #$1,d0
        lea      route_cells.l,a2
        move.w   0(a2,d0.w),$28(a0)
        bsr.w    release_actor_cell

        ; Clamp negative starting coordinates before measuring distances.
        tst.b    $42(a0)
        bpl.b    .check_row
        clr.b    $42(a0)

.check_row:
        tst.b    $43(a0)
        bpl.b    .select_order
        clr.b    $43(a0)

.select_order:
        cmpi.w   #$1,route_mode.l
        beq.b    .vertical_first
        cmpi.w   #$2,route_mode.l
        beq.b    .horizontal_first

        ; The default mode moves along the larger distance first. Ties favor X.
        move.b   $28(a0),d0
        sub.b    $42(a0),d0
        bpl.b    .row_distance
        neg.b    d0

.row_distance:
        move.b   $29(a0),d1
        sub.b    $43(a0),d1
        bpl.b    .compare_distances
        neg.b    d1

.compare_distances:
        cmp.b    d1,d0
        bcc.b    .horizontal_first

.vertical_first:
        bsr.w    step_vertical
        bsr.w    step_horizontal
        bra.w    finish_state_route

.horizontal_first:
        bsr.w    step_horizontal
        bsr.w    step_vertical
        bra.w    finish_state_route
