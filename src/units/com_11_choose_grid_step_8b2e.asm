; COM_11 +$8AD2 calls this movement decision from a scheduled task.
; A0 points to the moving record. The slot list selects a coordinate
; pair in Word RAM. Carry set indicates that no step was committed.

        org     $00ff8b2e

destination_blocked     equ     $00ff8b2c
horizontal_step         equ     $00ff8174
vertical_step           equ     $00ff8178
step_size               equ     $00ffcff6
slot_coordinates        equ     $0021ad74
find_record_slot        equ     $00ff8b10
test_grid_cell          equ     $00ff8c84
test_horizontal         equ     $00ff8bfa
test_vertical           equ     $00ff8c12
update_facing           equ     $00ff4ff4
refresh_record          equ     $00ff3efa

com_11_choose_grid_step_8b2e:
        clr.w   destination_blocked.l
        clr.b   $2c(a0)
        move.l  step_size.l,horizontal_step.l
        move.l  step_size.l,vertical_step.l
        bsr.b   find_record_slot
        lsl.w   #1,d5
        lea     slot_coordinates.l,a5
        move.b  (a5,d5.w),d0
        move.b  1(a5,d5.w),d1
        movem.l d5/a5,-(a7)
        bsr.w   test_grid_cell
        movem.l (a7)+,d5/a5
        bcc.b   measure
        move.w  #$ffff,destination_blocked.l

; Use unsigned distances in D2 and D3. Keep the signs in the steps.
measure:
        move.b  (a5,d5.w),d2
        sub.b   $42(a0),d2
        bpl.b   measure_y
        neg.l   horizontal_step.l
        neg.b   d2
measure_y:
        move.b  1(a5,d5.w),d3
        sub.b   $43(a0),d3
        bpl.b   choose_axis
        neg.l   vertical_step.l
        neg.b   d3
choose_axis:
        cmp.b   d3,d2
        bcc.b   horizontal_first
        bsr.w   test_vertical
        bcc.w   commit_y
        tst.w   destination_blocked.l
        bne.b   blocked
        tst.b   d2
        beq.b   blocked
        bsr.w   test_horizontal
        bcc.w   commit_x
        bra.b   blocked
horizontal_first:
        tst.b   d2
        beq.b   blocked
        bsr.w   test_horizontal
        bcc.w   commit_x
        tst.w   destination_blocked.l
        bne.b   blocked
        bsr.w   test_vertical
        bcc.w   commit_y
blocked:
        move.b  #1,$2c(a0)
        move.b  $ffc01e.l,d0
        cmp.b   $41(a0),d0
        beq.b   no_change
        move.b  d0,$41(a0)
        bsr.w   update_facing
        bsr.w   refresh_record
no_change:
        ori.w   #1,sr
        rts

        ds.b    48      ; Separate matched neighbor tests +$8BFA and +$8C12.

; Commit one coordinate and clear the velocity on the other axis.
commit_y:
        move.b  d1,$43(a0)
        clr.l   $12(a0)
        move.l  vertical_step.l,$16(a0)
        move.b  #2,$41(a0)
        tst.l   vertical_step.l
        bpl.b   y_done
        move.b  #6,$41(a0)
y_done:
        andi.w  #$fffe,sr
        rts

; The horizontal path also saves the current continuation.
commit_x:
        move.b  d0,$42(a0)
        move.l  2(a0),$38(a0)
        clr.l   $16(a0)
        move.l  horizontal_step.l,$12(a0)
        move.b  #0,$41(a0)
        tst.l   horizontal_step.l
        bpl.b   x_done
        move.b  #4,$41(a0)
x_done:
        andi.w  #$fffe,sr
        rts
