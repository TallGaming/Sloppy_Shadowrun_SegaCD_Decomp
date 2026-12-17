; Move the selected actor one cell or return control to the saved battle task.
; COM_11.P [$95b6,$980e)  |  600 bytes  |  entry evidence +$9334
; A0 points to the task record. Calls use the COM_11 RAM layout.

        org      $00ff95b6

view_column                    equ     $0021ab9f
view_row                       equ     $0021aba1
grid_width                     equ     $0021aba2
grid_height                    equ     $0021aba4
scroll_direction               equ     $0021abaa
scroll_x                       equ     $0021abd0
scroll_y                       equ     $0021abd2
call_view_vector               equ     $00ff3b2e
set_record_delay               equ     $00ff3cd2
yield_record                   equ     $00ff3cea
update_scene_motion            equ     $00ff3d04
tick_record_frame              equ     $00ff3e98
refresh_record                 equ     $00ff3efa
test_grid_step                 equ     $00ff4ece
update_facing                  equ     $00ff4ff4
queue_request_byte             equ     $00ff8f96
direction_input                equ     $00ffc3f8
button_input                   equ     $00ffc3f9

poll_battle_grid_input_com11:
        ; Save the return PC at +$38 and install the input poll at +$02.
        movem.l  (a7)+,d1
        move.l   d1,$38(a0)
        move.l   #.poll_input,$2(a0)

        ; The observed task resumed here with +$9338 saved in the same record.
.poll_input:
        move.b   direction_input.l,d0
        btst     #$2,d0
        bne.w    .left
        btst     #$3,d0
        bne.w    .right
        btst     #$0,d0
        bne.b    .up
        btst     #$1,d0
        bne.b    .down
        bsr.w    tick_record_frame
        move.b   button_input.l,d0
        or.b     $2d(a0),d0
        btst     #$6,d0
        bne.w    .accept_choice
        btst     #$4,d0
        bne.w    .alternate_choice
        rts

        ; Roll back a rejected row change before refreshing the display.
.up:
        move.b   #$6,$41(a0)
        bsr.w    update_facing
        tst.b    $43(a0)
        beq.w    refresh_record
        subq.b   #$1,$43(a0)
        bsr.w    test_grid_step
        bcc.b    .step_up
        addq.b   #$1,$43(a0)
        bra.w    refresh_record

.step_up:
        clr.l    $12(a0)
        move.l   #$ffff0000,$16(a0)
        bra.w    .check_scroll

.down:
        move.b   #$2,$41(a0)
        bsr.w    update_facing
        clr.w    d0
        move.b   $43(a0),d0
        addq.w   #$1,d0
        cmp.w    grid_height.l,d0
        bcc.w    refresh_record
        move.b   d0,$43(a0)
        bsr.w    test_grid_step
        bcc.b    .step_down
        subq.b   #$1,$43(a0)
        bra.w    refresh_record

.step_down:
        clr.l    $12(a0)
        move.l   #$10000,$16(a0)
        bra.w    .check_scroll

        ; The same carry convention applies to column changes.
.left:
        move.b   #$4,$41(a0)
        bsr.w    update_facing
        tst.b    $42(a0)
        beq.w    refresh_record
        subq.b   #$1,$42(a0)
        bsr.w    test_grid_step
        bcc.b    .step_left
        addq.b   #$1,$42(a0)
        bra.w    refresh_record

.step_left:
        move.l   #$ffff0000,$12(a0)
        clr.l    $16(a0)
        bra.w    .check_scroll

.right:
        move.b   #$0,$41(a0)
        bsr.w    update_facing
        clr.w    d0
        move.b   $42(a0),d0
        addq.w   #$1,d0
        cmp.w    grid_width.l,d0
        bcc.w    refresh_record
        move.b   d0,$42(a0)
        bsr.w    test_grid_step
        bcc.b    .step_right
        subq.b   #$1,$42(a0)
        bra.w    refresh_record

.step_right:
        move.l   #$10000,$12(a0)
        clr.l    $16(a0)
        bra.w    .check_scroll

        ; Compare the new cell with the view thresholds and set the scroll mask.
.check_scroll:
        tst.w    $12(a0)
        bne.w    .horizontal
        tst.w    $16(a0)
        bpl.b    .scroll_down
        clr.b    $2c(a0)
        move.b   #$7,d0
        add.b    view_row.l,d0
        cmp.b    $43(a0),d0
        bcs.w    .animate_step
        move.b   #$1,scroll_direction.l
        move.b   #$1,$2c(a0)
        bra.w    .animate_step

.scroll_down:
        clr.b    $2c(a0)
        move.b   #$7,d0
        add.b    view_row.l,d0
        cmp.b    $43(a0),d0
        bhi.w    .animate_step
        move.b   #$2,scroll_direction.l
        move.b   #$1,$2c(a0)
        bra.w    .animate_step

.horizontal:
        tst.w    $12(a0)
        bpl.b    .scroll_right
        clr.b    $2c(a0)
        move.b   #$a,d0
        add.b    view_column.l,d0
        cmp.b    $42(a0),d0
        bcs.b    .animate_step
        move.b   #$4,scroll_direction.l
        move.b   #$1,$2c(a0)
        bra.w    .animate_step

.scroll_right:
        clr.b    $2c(a0)
        move.b   #$a,d0
        add.b    view_column.l,d0
        cmp.b    $42(a0),d0
        bhi.b    .animate_step
        move.b   #$8,scroll_direction.l
        move.b   #$1,$2c(a0)
        bra.w    .animate_step

        ; Animate the step over sixteen ticks and preserve button presses.
.animate_step:
        move.w   #$10,d0
        bsr.w    set_record_delay
        bsr.w    update_scene_motion
        tst.b    $2c(a0)
        beq.b    .latch_input
        move.w   $12(a0),scroll_x.l
        move.w   $16(a0),scroll_y.l
        bsr.w    call_view_vector

.latch_input:
        bsr.w    tick_record_frame
        move.b   button_input.l,d0
        or.b     d0,$2d(a0)
        bsr.w    yield_record
        move.l   #.poll_input,$2(a0)
        bra.w    .poll_input

.alternate_choice:
        move.w   #$3,d0
        move.w   #$1,$ffce5a.l
        bra.b    .resume_caller

.accept_choice:
        move.w   #$2,d0

        ; Publish the saved continuation. The scheduler resumes it on a later tick.
.resume_caller:
        bsr.w    queue_request_byte
        ori.b    #$80,$6(a0)
        clr.b    $2d(a0)
        clr.w    $ffce14.l
        move.l   $38(a0),$2(a0)
        rts
