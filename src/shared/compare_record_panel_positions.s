; Compare the grid positions of two selected records.
; COM_10.P [0x5CAC,0x5CFA), 78 bytes in 31 overlays.
; The pointers at $21ABDA and $21ABDE must identify records. Their bytes
; +$42 and +$43 are compared as unsigned X and Y coordinates. The output
; words at $21AC38 and $21AC3A contain complementary X/Y selection bits.
; D0-D3, A1, A2 and condition codes change. The first output word is also
; temporarily written as 1 on one path. Pointer bounds are not proven.

        org     $00ff5cac

first_record_pointer    equ     $0021abda
second_record_pointer   equ     $0021abde
first_panel_position    equ     $0021ac38
second_panel_position   equ     $0021ac3a

compare_record_panel_positions:
        movea.l first_record_pointer.l,a1
        movea.l second_record_pointer.l,a2
        clr.w   d2
        move.w  #1,d3
        move.b  $42(a1),d0
        move.b  $43(a1),d1
        cmp.b   $43(a2),d1
        bcs.b   .compare_x
        move.w  #1,first_panel_position.l
        move.w  #1,d2
        clr.w   d3
.compare_x:
        ori.w   #2,d3
        cmp.b   $42(a2),d0
        bcs.b   .save_positions
        ori.w   #2,d2
        andi.w  #$fffd,d3
.save_positions:
        move.w  d2,first_panel_position.l
        move.w  d3,second_panel_position.l
        rts

compare_record_panel_positions_end:
        ifne    compare_record_panel_positions_end-compare_record_panel_positions-$4e
        fail    "record panel position comparison size changed"
        endif
