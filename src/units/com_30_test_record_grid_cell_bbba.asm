; Shadowrun Sega CD -- COM_30.P test a record position against the game grid
;
; Canonical [0xBBBA,0xBC06), 76 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0xBA68, +0xBB20 enter this routine.
; The layout and game-record or grid data match the maintained test_record_grid_cell_com62 path.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ffbbba

grid_width                     equ     $0021aba2
grid_height                    equ     $0021aba4
lookup_record_grid_cell        equ     $00ff4e88

com_30_test_record_grid_cell_bbba:
        ; Check the record grid coordinates.
        move.b    $42(a0),d0
        move.b    $43(a0),d1
        cmpi.b    #$ff,d0
        beq.w     com_30_test_record_grid_cell_bbba_accept_cell
        cmp.w     grid_width.l,d0
        bcc.w     com_30_test_record_grid_cell_bbba_accept_cell
        cmpi.b    #$ff,d1
        beq.w     com_30_test_record_grid_cell_bbba_accept_cell
        cmp.w     grid_height.l,d1
        bcc.w     com_30_test_record_grid_cell_bbba_accept_cell
        bsr.w     lookup_record_grid_cell
        cmpi.b    #$80,(a1)
        bcc.b     com_30_test_record_grid_cell_bbba_reject_cell
        cmpi.b    #$20,(a1)
        bcc.b     com_30_test_record_grid_cell_bbba_accept_cell
        move.b    (a1),d0
        bne.b     com_30_test_record_grid_cell_bbba_reject_cell
com_30_test_record_grid_cell_bbba_accept_cell:
        ; Report an accepted cell.
        andi.w    #$fffe,sr
        rts
com_30_test_record_grid_cell_bbba_reject_cell:
        ; Report a rejected cell.
        ori.w     #$1,sr
        rts

com_30_test_record_grid_cell_bbba_end:
        ifne    com_30_test_record_grid_cell_bbba_end-com_30_test_record_grid_cell_bbba-$4c
        fail    "com_30_test_record_grid_cell_bbba size changed"
        endif
