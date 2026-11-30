; Shadowrun Sega CD -- SRUN_A.P nine-byte table text renderer at +0x717E
;
; Canonical [0x717E,0x719C), runtime $00FF717E-$00FF719C. Local dispatch
; code at +0x7132 supplies D1 values 1, 2, or 3 and reaches this routine by
; BSR.W at +0x713A/+0x7146/+0x715A/+0x716E or by tail branches at
; +0x7152/+0x7166/+0x717A.
; D1 is multiplied by nine to select a record in the overlay-local table at
; +0x72C2. The routine passes that record in A3 to the existing +0x7E56
; character renderer with D7=8, so the renderer consumes nine bytes. D5 is
; saved because the renderer updates its display position; D1 is used as a
; selector and is not preserved. No semantic labels are assigned to the
; encoded table contents or to the caller's menu state. Runtime behavior is
; unobserved.
;
; The four direct BSR call sites, three local tail-entry paths, local record
; table, and character-renderer call support inferred game-specific
; ownership. Exact bytes and the complete aligned instruction signature each
; occur once across the 46 verified executable-bearing files.

        org     $00ff717e

table_records           equ     $00ff72c2
character_renderer      equ     $00ff7e56

srun_a_table_text_renderer_717e:
        movem.l d5,-(sp)
        mulu.w  #$0009,d1
        lea     table_records.l,a3
        adda.l  d1,a3
        move.w  #$0008,d7
        bsr.w   character_renderer
        movem.l (sp)+,d5
        rts

srun_a_table_text_renderer_717e_end:
        ifne    srun_a_table_text_renderer_717e_end-$00ff719c
        fail    "SRUN_A table text renderer size/layout changed"
        endif
