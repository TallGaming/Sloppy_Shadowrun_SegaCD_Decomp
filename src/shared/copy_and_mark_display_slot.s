; Shadowrun Sega CD -- copy and mark one display slot
;
; Canonical spans include SRUN_M.PRG [0x5DCA,0x5E06) and
; SRUN_X.P [0x2F2E,0x2F6A). The adjacent pointer-registration callee at
; entry+$3C is a separate routine: it uses $FFCF66 in COM_68.P and $FFCF64
; in the other 34 files. This source does not include that callee.
; D0 selects a slot; A2 supplies its 32 bytes. D1 and A2-A3 are preserved.

        org     $00ff5dca

display_slot_data       equ     $00ffc8b0
display_slot_markers    equ     $00ffc8a8

copy_and_mark_display_slot:
        movem.l d1/a2-a3,-(a7)
        bsr.w   copy_and_mark_display_slot+$3c

        ; Compute the marker index and the 32-byte slot address.
        andi.w  #$0003,d0
        lsl.w   #1,d0
        move.w  d0,d1
        lsl.w   #4,d1
        andi.l  #$0000ffff,d1
        lea.l   display_slot_data.l,a3
        adda.l  d1,a3

        ; Copy eight longwords, then set the slot marker.
        move.w  #7,d1
.copy_longword:
        move.l  (a2)+,(a3)+
        dbra    d1,.copy_longword
        lea.l   display_slot_markers.l,a3
        move.w  #$ffff,0(a3,d0.w)
        movem.l (a7)+,d1/a2-a3
        rts

copy_and_mark_display_slot_end:
        ifne    copy_and_mark_display_slot_end-copy_and_mark_display_slot-$3c
        fail    "display slot copy size changed"
        endif
