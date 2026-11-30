; Shadowrun Sega CD -- SRUN_A.P paired-array transform at +0x607E
;
; Canonical range [0x607E,0x60A8), runtime $00FF607E-$00FF60A8. Three
; direct BSR.W callers at +0x6000, +0x6032 and +0x6038 establish this
; routine boundary in the neighboring state-update code. It visits 112
; words: A1 starts at $FFC658 and moves down by four bytes per pass while
; A2 starts at $FFC65C and moves up by four. For each loaded D0.W below
; $0200, it doubles the value, stores it through A1, negates it and stores
; that result through A2. Values at or above $0200 leave both locations
; unchanged. These literal address roles are preserved without assigning
; gameplay meanings. The three callers and unrelated adjacent handlers are
; outside the enrolled span.
;
; Exact bytes and complete aligned instruction signature each occur once
; across the 46 verified executable-bearing files. The overlay-local callers
; and the two-address state transform support inferred game-specific
; ownership. Runtime behavior remains unobserved.

        org     $00ff607e

array_left              equ     $00ffc658
array_right             equ     $00ffc65c

srun_a_array_transform_607e:
        lea.l   array_left.l,a1
        lea.l   array_right.l,a2
        move.w  #$006f,d4
.loop:
        move.w  (a1),d0
        cmpi.w  #$0200,d0
        bcc.b   .advance
        lsl.w   #1,d0
        move.w  d0,(a1)
        neg.w   d0
        move.w  d0,(a2)
.advance:
        subq.l  #4,a1
        addq.l  #4,a2
        dbra    d4,.loop
        rts

srun_a_array_transform_607e_end:
        ifne    srun_a_array_transform_607e_end-$00ff60a8
        fail    "SRUN_A paired-array transform size/layout changed"
        endif
