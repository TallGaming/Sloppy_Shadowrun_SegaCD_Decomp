; Shadowrun Sega CD -- SRUN_A.P local handler-state setup at +0x7826
;
; Canonical range [0x7826,0x7864), runtime $00FF7826-$00FF7864.
; Seven local overlay branches enter here after supplying A2, D2, D3 and D4.
; The routine registers the adjacent update entry at +0x7864 through the
; preserved allocator at +0x314E. On allocation success it copies those
; caller values into record offsets +$34, +$3C, +$1E and +$20, sets bytes
; $FFC415/$FFC414, and invokes the preserved +0x2D04 setup path while
; preserving A0. Record-field meanings and runtime behavior are unknown.
;
; Explicit operand and branch sizes retain the canonical 68000 encoding.

        org     $00ff7826

local_update_entry_7864 equ $00ff7864
record_allocator_314e   equ $00ff314e
record_setup_2d04        equ $00ff2d04
overlay_flag_c414        equ $00ffc414
overlay_flag_c415        equ $00ffc415

srun_a_local_handler_state_setup_7826:
        lea.l   local_update_entry_7864.l,a1
        bsr.w   record_allocator_314e
        bcc.b   .allocated
        rts
.allocated:
        move.b  #$ff,overlay_flag_c415.l
        move.b  #$ff,overlay_flag_c414.l
        move.l  a2,$0034(a1)
        move.l  d2,$003c(a1)
        move.w  d3,$001e(a1)
        move.w  d4,$0020(a1)
        movem.l a0,-(a7)
        movea.l a1,a0
        bsr.w   record_setup_2d04
        movem.l (a7)+,a0
        rts

srun_a_local_handler_state_setup_7826_end:
        ifne    srun_a_local_handler_state_setup_7826_end-$00ff7864
        fail    "SRUN_A local handler-state setup size/layout changed"
        endif
