; Shadowrun Sega CD -- SRUN_A.P object resource queue setup at +0x5C26
;
; Canonical [0x5C26,0x5C48), runtime $00FF5C26-$00FF5C48. The initializer
; at +0x5A3A calls this after setting A0+$26 to zero. A second caller at
; +0x5C02 maps object state through the local byte table at +0x5C0C, stores
; the selected value in A0+$26, and calls this same routine. The selector is
; scaled by $80 to index the resource data at $00235A80. The routine uses the
; same scaled offset with destination base $F800, sets D1=$40, and submits
; A1/D0/D1 to the existing queue helper at +0x3536. That helper remains
; outside this unit. The resource and object meanings are not labeled beyond
; the observed data flow. Runtime behavior is unobserved.
;
; These local object-state callers, the private resource base, and the
; indexed source/destination setup support inferred game-specific ownership.
; Exact bytes and the complete aligned instruction signature each occur once
; across the 46 verified executable-bearing files.

        org     $00ff5c26

object_resource_base   equ     $00235a80
queue_submit           equ     $00ff3536

srun_a_object_resource_queue_5c26:
        lea     object_resource_base.l,a1
        move.w  $0026(a0),d0
        lsl.w   #7,d0
        andi.l  #$0000ffff,d0
        adda.l  d0,a1
        addi.w  #$f800,d0
        move.w  #$0040,d1
        jsr     queue_submit(pc)
        rts

srun_a_object_resource_queue_5c26_end:
        ifne    srun_a_object_resource_queue_5c26_end-$00ff5c48
        fail    "SRUN_A object resource queue size/layout changed"
        endif
