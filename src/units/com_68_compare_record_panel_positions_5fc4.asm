; Shadowrun Sega CD -- COM_68.P compare selected-record grid positions
;
; Canonical [0x5FC4,0x6012), 78 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x5B54 enter this routine.
; The layout and game-record or grid data match the maintained compare_record_panel_positions path.
; This variant uses record coordinates at byte offsets +$41 and +$42.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff5fc4

first_record_pointer    equ     $0021abda
second_record_pointer   equ     $0021abde
first_panel_position    equ     $0021ac38
second_panel_position   equ     $0021ac3a

com_68_compare_record_panel_positions_5fc4:
        movea.l first_record_pointer.l,a1
        movea.l second_record_pointer.l,a2
        clr.w   d2
        move.w  #1,d3
        move.b  $41(a1),d0
        move.b  $42(a1),d1
        cmp.b   $42(a2),d1
        bcs.b   .compare_x
        move.w  #1,first_panel_position.l
        move.w  #1,d2
        clr.w   d3
.compare_x:
        ori.w   #2,d3
        cmp.b   $41(a2),d0
        bcs.b   .save_positions
        ori.w   #2,d2
        andi.w  #$fffd,d3
.save_positions:
        move.w  d2,first_panel_position.l
        move.w  d3,second_panel_position.l
        rts

com_68_compare_record_panel_positions_5fc4_end:
        ifne    com_68_compare_record_panel_positions_5fc4_end-com_68_compare_record_panel_positions_5fc4-$4e
        fail    "record panel position comparison size changed"
        endif
