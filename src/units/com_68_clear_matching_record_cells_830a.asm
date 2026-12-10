; Scan 32 record slots and clear the grid cell for each active record whose
; byte at +$47 matches the game selector. The matched cell-clear helper and
; the separate record helper remain outside this source.
;
; COM_68.P file+$830a; 56 code bytes.
; Mapped callers, canonical copies and all control-flow targets were checked.
; External helper bodies and data are outside this source.

        org     $00ff830a

existing_helper_3edc           equ     $00ff3edc
existing_com_68_record_cell_clear_5166_5166 equ     $00ff5166


; Entry.
clear_matching_record_cells_com68:
        lea.l     $ffd000.l,a0
        move.b    $ffcfc2.l,d0
        move.w    #$1f,d6

; Scan record.
clear_matching_record_cells_com68_scan_record:
        tst.w     $0(a0)
        beq.b     clear_matching_record_cells_com68_next_record
        cmp.b     $47(a0),d0
        bne.b     clear_matching_record_cells_com68_next_record
        movem.l   d0,-(a7)
        bsr.w     existing_com_68_record_cell_clear_5166_5166
        bsr.w     existing_helper_3edc
        movem.l   (a7)+,d0

; Next record.
clear_matching_record_cells_com68_next_record:
        adda.l    #$80,a0
        dbra      d6,clear_matching_record_cells_com68_scan_record
        rts
