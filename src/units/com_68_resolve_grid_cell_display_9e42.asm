; Shadowrun Sega CD -- COM_68.P resolve a record grid-cell display
;
; Canonical [0x9E42,0x9E92), 80 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x99C8, +0x9A12, +0x9A54, +0x9A9E, +0x9CD4, +0x9D1E, +0x9D60, +0x9DAA enter this routine.
; The layout and game-record or grid data match the maintained resolve_grid_cell_display path.
; This variant accepts high-byte record indices below 64.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff9e42

display_limit           equ     $00ffce00
record_table            equ     $00ffd000

com_68_resolve_grid_cell_display_9e42:
        tst.b   $2d(a0)
        bne.b   .accept
        bsr.w   com_68_resolve_grid_cell_display_9e42+$88
        move.w  (a1),d0
        andi.w  #$00ff,d0
        beq.b   .reject
        move.w  display_limit.l,d1
        addq.w  #1,d1
        cmp.w   d0,d1
        bcs.b   .reject
        move.w  (a1),d0
        lsr.w   #8,d0
        beq.b   .fallback
        cmpi.w  #$0040,d0
        bcc.b   .fallback
        andi.w  #$003f,d0
        mulu.w  #$0080,d0
        addi.l  #record_table,d0
        movea.l d0,a1
        bsr.w   com_68_resolve_grid_cell_display_9e42-$3ec8
        bra.b   .accept
.fallback:
        bsr.w   com_68_resolve_grid_cell_display_9e42-$3e90
.accept:
        andi.w  #$fffe,sr
        rts
.reject:
        ori.w   #1,sr
        rts

com_68_resolve_grid_cell_display_9e42_end:
        ifne    com_68_resolve_grid_cell_display_9e42_end-com_68_resolve_grid_cell_display_9e42-$50
        fail    "grid cell display resolver size changed"
        endif
