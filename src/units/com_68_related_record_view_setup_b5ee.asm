; COM_68.P [B5EE,B690), 162 bytes.
; Resume of interrupted review; complete independent record-view initializer.
; Use record byte 7F to select an $80-byte pool entry at FFD000, call
; preserved 9ECA and check returned byte 1 against FFCE00+1. On eligibility,
; publish selector at 21ABE4 and allocate callback record B690. Link parent
; at child+30, copy selector and grid cell 41/42, and initialize style/state.
; Maintained view-bounds helper 9B3C consumes those coordinates after 51D8
; and service 8E00. This concrete pool, parent/child and grid/view flow
; supports inferred game ownership. All lookup/allocator/helper/callback
; and data bytes preserved; field meanings, supplier and runtime unknown.
        org $00FFB5EE
com_68_related_record_view_setup_b5ee:
        clr.w     ($21abe4).l
        movem.l   a0,-(a7)
        clr.w     d0
        move.b    $7f(a0),d0
        mulu.w    #$80,d0
        addi.l    #$ffd000,d0
        movea.l   d0,a0
        bsr.w     $ff9eca
        clr.w     d0
        move.b    $1(a1),d0
        beq.s     .reject
        move.w    ($ffce00).l,d1
        addq.w    #$1,d1
        cmp.w     d0,d1
        bcc.s     .eligible
.reject:
        movem.l   (a7)+,a0
        rts       
.eligible:
        movem.l   (a7)+,a0
        clr.w     d0
        move.b    $7f(a0),d0
        move.w    d0,($21abe4).l
; Allocate a distinct child record and retain its parent linkage.
        lea       ($ffb690).l,a1
        bsr.w     $ff3e1c
        bcc.s     .allocated
        rts       
.allocated:
        move.l    a0,$30(a1)
        move.b    #$ff,$2c(a0)
        move.b    $7f(a0),$7f(a1)
        move.b    $41(a0),d0
        move.b    $42(a0),d1
        move.b    d0,$41(a1)
        move.b    d1,$42(a1)
        move.b    #$a3,$6(a1)
        move.w    #$1,$8(a1)
        movem.l   a0,-(a7)
        movea.l   a1,a0
        bsr.w     $ff51d8
        move.w    #$8e00,d0
        jsr       ($ff31e8).l
        bsr.w     $ff9b3c
        movem.l   (a7)+,a0
        rts       
        ifne *-$00FFB690
        fail "com_68_related_record_view_setup_b5ee end mismatch"
        endif
