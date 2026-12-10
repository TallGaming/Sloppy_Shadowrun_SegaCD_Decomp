; Test a record grid cell for COM_62.
; COM_62.P [0xBAAE,0xBAFA); 76 bytes in 2 game images.
; Check record coordinates +$42/+$43 against the matched grid width
; and height, then inspect the cell through the existing helper. Return
; the original carry result. Grid bounds remain unproven.

        org     $00ffbaae

grid_width                     equ     $0021aba2
grid_height                    equ     $0021aba4
lookup_record_grid_cell        equ     $00ff4e88

test_record_grid_cell_com62:
        ; Check the record grid coordinates.
        move.b    $42(a0),d0
        move.b    $43(a0),d1
        cmpi.b    #$ff,d0
        beq.w     test_record_grid_cell_com62_accept_cell
        cmp.w     grid_width.l,d0
        bcc.w     test_record_grid_cell_com62_accept_cell
        cmpi.b    #$ff,d1
        beq.w     test_record_grid_cell_com62_accept_cell
        cmp.w     grid_height.l,d1
        bcc.w     test_record_grid_cell_com62_accept_cell
        bsr.w     lookup_record_grid_cell
        cmpi.b    #$80,(a1)
        bcc.b     test_record_grid_cell_com62_reject_cell
        cmpi.b    #$20,(a1)
        bcc.b     test_record_grid_cell_com62_accept_cell
        move.b    (a1),d0
        bne.b     test_record_grid_cell_com62_reject_cell
test_record_grid_cell_com62_accept_cell:
        ; Report an accepted cell.
        andi.w    #$fffe,sr
        rts
test_record_grid_cell_com62_reject_cell:
        ; Report a rejected cell.
        ori.w     #$1,sr
        rts

test_record_grid_cell_com62_end:
        ifne    test_record_grid_cell_com62_end-test_record_grid_cell_com62-$4c
        fail    "test_record_grid_cell_com62 size changed"
        endif
