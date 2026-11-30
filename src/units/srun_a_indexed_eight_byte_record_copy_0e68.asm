; Shadowrun Sega CD -- SRUN_A.P indexed eight-byte record copy at +0x0E68
;
; Canonical [0x0E68,0x0E8C), runtime $00FF0E68-$00FF0E8C. The word at
; $FFBD34 is shifted left by three in D0, added to table base $FFBF5E, and
; two consecutive longwords are copied to the eight-byte buffer at $FFCF9A.
; D0, A1, and A2 are restored. The final MOVE.L sets N/Z and clears C/V;
; X retains the value from the earlier shift. Local callers scan or update
; the copied buffer; its entries' meaning is unknown.
; This overlay-local table path supports game-specific ownership as an
; inference. Runtime behavior remains unobserved.
        org     $00ff0e68

state_record_index equ $00ffbd34
state_record_table equ $00ffbf5e
state_record_buffer equ $00ffcf9a

srun_a_indexed_eight_byte_record_copy_0e68:
        movem.l d0/a1-a2,-(a7)
        lea.l   state_record_buffer.l,a2
        move.w  state_record_index.l,d0
        lsl.w   #3,d0
        lea.l   state_record_table.l,a1
        adda.w  d0,a1
        move.l  (a1)+,(a2)+
        move.l  (a1)+,(a2)+
        movem.l (a7)+,d0/a1-a2
        rts

srun_a_indexed_eight_byte_record_copy_0e68_end:
        ifne    srun_a_indexed_eight_byte_record_copy_0e68_end-$00ff0e8c
        fail    "SRUN_A indexed record copy size/layout changed"
        endif
