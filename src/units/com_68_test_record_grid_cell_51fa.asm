; Shadowrun Sega CD -- COM_68.P test a selected-record grid cell
;
; Canonical [0x51FA,0x523C), 66 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x9678, +0x96B6, +0x96EA, +0x9728 enter this routine.
; The layout and game-record or grid data match the maintained test_record_grid_cell path.
; This variant uses record coordinates at byte offsets +$41 and +$42.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff51fa

grid_width              equ     $0021aba2
grid_pointer                   equ     $00ffcfb6

com_68_test_record_grid_cell_51fa:
        clr.w   d0
        move.b  $42(a0),d0
        move.w  grid_width.l,d1
        lsl.w   #1,d1
        mulu.w  d1,d0
        clr.l   d1
        move.b  $41(a0),d1
        lsl.w   #1,d1
        add.l   d1,d0
        movea.l grid_pointer.l,a1
        adda.l  d0,a1
        move.w  (a1),d0
        andi.w  #$00ff,d0
        beq.b   .reject
        clr.w   d1
        move.b  $49(a0),d1
        addq.w  #1,d1
        cmp.w   d0,d1
        bcs.b   .reject
        andi.w  #$fffe,sr
        rts
.reject:
        ori.w   #1,sr
        rts

com_68_test_record_grid_cell_51fa_end:
        ifne    com_68_test_record_grid_cell_51fa_end-com_68_test_record_grid_cell_51fa-$42
        fail    "record grid cell test size changed"
        endif
