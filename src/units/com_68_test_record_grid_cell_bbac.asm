; Shadowrun Sega CD -- COM_68.P test a record position against the game grid
;
; Canonical [0xBBAC,0xBBF8), 76 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0xBA3E, +0xBB08 enter this routine.
; The layout and game-record or grid data match the maintained test_record_grid_cell_com62 path.
; This variant uses record coordinates at byte offsets +$41 and +$42.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ffbbac

grid_width                     equ     $0021aba2
grid_height                    equ     $0021aba4
lookup_record_grid_cell        equ     $00ff8eac

com_68_test_record_grid_cell_bbac:
        ; Check the record grid coordinates.
        move.b    $41(a0),d0
        move.b    $42(a0),d1
        cmpi.b    #$ff,d0
        beq.w     com_68_test_record_grid_cell_bbac_accept_cell
        cmp.w     grid_width.l,d0
        bcc.w     com_68_test_record_grid_cell_bbac_accept_cell
        cmpi.b    #$ff,d1
        beq.w     com_68_test_record_grid_cell_bbac_accept_cell
        cmp.w     grid_height.l,d1
        bcc.w     com_68_test_record_grid_cell_bbac_accept_cell
        bsr.w     lookup_record_grid_cell
        cmpi.b    #$80,(a1)
        bcc.b     com_68_test_record_grid_cell_bbac_reject_cell
        cmpi.b    #$20,(a1)
        bcc.b     com_68_test_record_grid_cell_bbac_accept_cell
        move.b    (a1),d0
        bne.b     com_68_test_record_grid_cell_bbac_reject_cell
com_68_test_record_grid_cell_bbac_accept_cell:
        ; Report an accepted cell.
        andi.w    #$fffe,sr
        rts
com_68_test_record_grid_cell_bbac_reject_cell:
        ; Report a rejected cell.
        ori.w     #$1,sr
        rts

com_68_test_record_grid_cell_bbac_end:
        ifne    com_68_test_record_grid_cell_bbac_end-com_68_test_record_grid_cell_bbac-$4c
        fail    "com_68_test_record_grid_cell_bbac size changed"
        endif
