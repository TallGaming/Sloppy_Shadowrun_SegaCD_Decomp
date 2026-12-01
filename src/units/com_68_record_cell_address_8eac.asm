; COM_68.P [0x8EAC,0x8ED0), ten instructions through RTS.
; D0/D1 low bytes select a word cell in the local record-association buffer.
; A1 = FFCFB6 + 2*x + y*((word 21ABA2 << 1) modulo 65536).
; Preserve the long masks, word stride shift, unsigned multiply and long sum.
; Callers validate bounds against 21ABA2/21ABA4 and inspect the cell's
; high byte as a record index (0x80-byte records at FFD000), or a class.
; This is the same cell protocol used by matched clear/assign routines.
; Ownership is inferred from local state/record flow; precise field,
; helper/supplier meanings and runtime remain unknown.
        org     $FF8EAC
record_cell_address:
        andi.l  #$000000FF,d0
        andi.l  #$000000FF,d1
        move.w  ($21ABA2).l,d2
        lsl.w   #1,d2
        mulu.w  d2,d1
        lsl.l   #1,d0
        add.l   d1,d0
        movea.l ($FFCFB6).l,a1
        adda.l  d0,a1
        rts
        ifne    *-$FF8ED0
        fail    "COM_68 record-cell address end mismatch"
        endif
