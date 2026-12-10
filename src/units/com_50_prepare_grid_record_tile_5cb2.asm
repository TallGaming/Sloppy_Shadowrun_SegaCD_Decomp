; Shadowrun Sega CD -- COM_50.P prepare a grid-record tile for the existing transfer helper
;
; Canonical [0x5CB2,0x5CEA), 56 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x9E90 enter this routine.
; The layout and game-record or grid data match the maintained prepare_grid_record_tile_com12 path.
; A mapped branch at +0x5CA8 enters the labeled internal entry at +$0A.
; That entry takes caller-supplied A1, A3 and D5. The transfer helper remains separate.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff5cb2

record_tile_values             equ     $0021ac36
overlay_tile_table             equ     $00ffa530
preserved_frame_transfer       equ     $00ff4020

com_50_prepare_grid_record_tile_5cb2:
        ; Select the record-specific grid tile and resource.
        move.w    #$5280,d5
        lea.l     record_tile_values.l,a3
com_50_prepare_grid_record_tile_5cb2_record_tile_entry:
        ; Internal entry: the caller supplies the record, tile table and tile code.
        clr.w     d0
        move.b    $44(a1),d0
        move.w    d0,d2
        mulu.w    #$200,d0
        addi.l    #$200200,d0
        movea.l   d0,a1
        lea.l     overlay_tile_table.l,a2
        clr.w     d1
        move.b    (a2,d2.w),d1
        lsl.w     #$1,d1
        move.w    d1,(a3)
        move.w    d5,d0
        move.w    #$100,d1
        bra.w     preserved_frame_transfer

com_50_prepare_grid_record_tile_5cb2_end:
        ifne    com_50_prepare_grid_record_tile_5cb2_end-com_50_prepare_grid_record_tile_5cb2-$38
        fail    "com_50_prepare_grid_record_tile_5cb2 size changed"
        endif
