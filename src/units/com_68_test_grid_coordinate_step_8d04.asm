; Shadowrun Sega CD -- COM_68.P Test a grid-coordinate step and return its carry result.
;
; Canonical [0x8D04,0x8D6A), 102 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x8DE2 enter this routine.
; D0 and D1 carry the grid coordinates. Carry set rejects the step;
; carry clear accepts it. The matched coordinate-run caller uses this result.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff8d04

grid_width                     equ     $0021aba2
grid_height                    equ     $0021aba4
com_68_record_cell_address_8eac_entry equ     $00ff8eac
existing_overlay_helper_8f9a   equ     $00ff8f9a

com_68_test_grid_coordinate_step_8d04:
        ; Test a grid-coordinate step and return its carry result.
        movem.l   d0-d3/d6/a1,-(a7)
        andi.w    #$ff,d0
        andi.w    #$ff,d1
        cmpi.b    #$ff,d0
        beq.w     .accept_step
        cmp.w     grid_width.l,d0
        bcc.w     .accept_step
        cmpi.b    #$ff,d1
        beq.w     .accept_step
        cmp.w     grid_height.l,d1
        bcc.w     .accept_step
        bsr.w     com_68_record_cell_address_8eac_entry
        tst.b     (a1)
        beq.b     .accept_step
        cmpi.b    #$80,(a1)
        bcc.b     .reject_step
        cmpi.b    #$20,(a1)
        bcc.b     .accept_step
        move.b    (a1),d0
        bsr.w     existing_overlay_helper_8f9a
        cmpi.b    #$4,$47(a1)
        bcc.b     .reject_step
.accept_step:
        movem.l   (a7)+,d0-d3/d6/a1
        andi.w    #$fffe,sr
        rts
.reject_step:
        movem.l   (a7)+,d0-d3/d6/a1
        ori.w     #$1,sr
        rts

com_68_test_grid_coordinate_step_8d04_end:
        ifne    com_68_test_grid_coordinate_step_8d04_end-$00ff8d6a
        fail    "com_68_test_grid_coordinate_step_8d04 size changed"
        endif
