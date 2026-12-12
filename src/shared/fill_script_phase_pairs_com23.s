; COM_23.P +$7C7E | 2 mapped copies.
; Build 112 pairs for the script record effect. The second phase differs
; by $80. Advance the starting phase after all pairs are written.

        org     $00ff7c7e

sample_phase             equ     $00ff3cfa
phase_pairs              equ     $00ffb99c

fill_script_phase_pairs:
        lea.l   phase_pairs.l,a1
        move.b  $38(a0),d0
        move.w  $3a(a0),d1
        addq.w  #$1,d1
        move.w  #$6f,d3

next_pair:
        bsr.w   sample_phase
        swap    d2
        move.w  d2,(a1)+
        addq.l  #$2,a1
        movem.l d0,-(a7)
        addi.b  #$80,d0
        bsr.w   sample_phase
        swap    d2
        move.w  d2,(a1)+
        addq.l  #$2,a1
        movem.l (a7)+,d0
        add.w   $26(a0),d0
        dbra    d3,next_pair
        move.b  $39(a0),d0
        add.b   d0,$38(a0)
        rts
