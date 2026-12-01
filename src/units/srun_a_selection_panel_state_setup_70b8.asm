; Shadowrun Sega CD -- SRUN_A selection-panel state setup at +0x70B8
;
; Canonical [0x70B8,0x70FA), runtime $00FF70B8-$00FF70FA. The local
; callback at +0x6AF2 reaches this routine after selecting state $8D1A and
; passing through +0x42DC/+0x3250. It clears $21AB10/$21AB12, invokes the
; matched panel renderer at +0x719C, then makes three $100-spaced passes
; from D5=$C52E. A zero byte at $21AB0C calls the adjacent +0x728E routine;
; a nonzero byte is decremented. It finishes by calling the matched
; selection-text dispatcher at +0x70FA. Field and display meanings remain
; unknown; ownership is inferred from the registered overlay-local callback
; and neighboring matched routines. Runtime behavior is unobserved.
;
; Exact bytes and the complete aligned instruction signature each occur once
; across the 46 hash-verified executable-bearing files.

        org     $00ff70b8

panel_state_word        equ     $0021ab10
panel_state_byte        equ     $0021ab12
panel_selection_byte    equ     $0021ab0c
panel_renderer_719c     equ     $00ff719c
panel_row_handler_728e  equ     $00ff728e
text_dispatcher_70fa    equ     $00ff70fa

srun_a_selection_panel_state_setup_70b8:
        move.w  $00ffcff4.l,d0
        bsr.w   $00ffb8ec
        clr.w   panel_state_word.l
        clr.b   panel_state_byte.l
        bsr.w   panel_renderer_719c
        move.w  #$c52e,d5
        move.b  panel_selection_byte.l,d1
        move.w  #$0002,d6
.panel_row_loop:
        tst.b   d1
        bne.b   .advance_row
        bsr.w   panel_row_handler_728e
        bra.b   .next_row
.advance_row:
        subq.b  #$01,d1
.next_row:
        addi.w  #$0100,d5
        dbra    d6,.panel_row_loop
        bsr.w   text_dispatcher_70fa
        rts

srun_a_selection_panel_state_setup_70b8_end:
        ifne    srun_a_selection_panel_state_setup_70b8_end-$00ff70fa
        fail    "SRUN_A selection-panel state setup size/layout changed"
        endif
