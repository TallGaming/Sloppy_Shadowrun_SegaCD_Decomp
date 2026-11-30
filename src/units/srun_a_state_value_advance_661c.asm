; Shadowrun Sega CD -- SRUN_A.P state-value advance handler at +0x661C
;
; Canonical [0x661C,0x664E), runtime $00FF661C-$00FF664E. Pointer slot
; +0x4FBE in the local table at +0x4F82 selects dispatcher +0x635E. Its
; compare chain branches to this handler at +0x6382 when D0 is five. The
; handler indexes $FFC2A7 with $FFCF F4, increments that byte, and writes
; value nine when the increment reaches seven or more. It then calls the
; existing +0x7DB4/+0x7DC2 helpers with D0=$03E8 and refreshes the compact
; selection list through the existing +0x6680 builder. The numeric value and
; state meaning are not identified. The table-selected dispatcher path,
; overlay-local state update and list refresh support inferred
; game-specific ownership. Runtime behavior is unobserved.
;
; Exact bytes and the complete aligned instruction signature each occur once
; across the 46 hash-verified executable-bearing files. Shared helper bodies
; remain outside this source.

        org     $00ff661c

state_value_table       equ     $00ffc2a7
selected_value_index    equ     $00ffcff4
state_value_helper      equ     $00ff7db4
state_display_helper    equ     $00ff7dc2
selection_list_builder equ     $00ff6680

srun_a_state_value_advance_661c:
        lea.l   state_value_table.l,a1
        move.w  selected_value_index.l,d0
        move.b  (a1,d0.w),d1
        addq.b  #$01,d1
        cmpi.b  #$07,d1
        bcs.s   srun_a_state_value_advance_store
        move.b  #$09,d1

srun_a_state_value_advance_store:
        move.b  d1,(a1,d0.w)
        move.w  #$03e8,d0
        bsr.w   state_value_helper
        bsr.w   state_display_helper
        bsr.w   selection_list_builder
        rts

srun_a_state_value_advance_661c_end:
        ifne    srun_a_state_value_advance_661c_end-$00ff664e
        fail    "SRUN_A state-value advance size/layout changed"
        endif
