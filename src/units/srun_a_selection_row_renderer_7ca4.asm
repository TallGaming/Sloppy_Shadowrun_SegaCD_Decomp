; Shadowrun Sega CD -- SRUN_A.P selection-row renderer at +0x7CA4
;
; Canonical [0x7CA4,0x7D22), runtime $00FF7CA4-$00FF7D22. The menu setup
; paths call +0x7CA4 after initializing the local cursor fields, while the
; increment path at +0x7BAA calls the alternate entry at +0x7CAA after
; advancing the cursor. The two entries share the row-drawing loop. The
; alternate entry wraps its row index by the entry count when subtracting
; three would go negative. Both use A0-relative words +$40/+42 as cursor and
; count inputs. The routine selects one of two local row layouts from
; $FFCFE9 and passes up to four rows from $00237400 to the existing helper at
; +0x7D22. The state labels and resource contents remain unnamed. This local
; cursor contract, menu callers, and private resource path support inferred
; game-specific ownership. Runtime behavior is unobserved.
;
; Exact bytes and the complete aligned instruction signature each occur once
; across the 46 hash-verified executable-bearing files.

        org     $00ff7ca4

cursor_index_offset    equ     $0040
entry_count_offset     equ     $0042
layout_selector        equ     $00ffcfe9
row_width_register     equ     $00ffcf86
row_height_register    equ     $00ffcf88
row_resource_base      equ     $00237400
row_renderer           equ     $00ff7d22

srun_a_selection_row_renderer_7ca4:
        move.w  cursor_index_offset(a0),d3
        bra.s   srun_a_selection_row_renderer_draw_rows

; +0x7CAA is a second direct-call entry used by the increment path.
srun_a_selection_row_renderer_wrap_entry_7caa:
        move.w  cursor_index_offset(a0),d3
        subq.w  #$03,d3
        bpl.s   srun_a_selection_row_renderer_draw_rows
        move.w  entry_count_offset(a0),d0
        add.w   d0,d3

srun_a_selection_row_renderer_draw_rows:
        move.w  #$0060,row_width_register.l
        move.w  #$0017,row_height_register.l
        cmpi.b  #$01,layout_selector.l
        bne.s   srun_a_selection_row_renderer_layout_selected
        move.w  #$0048,row_width_register.l
        move.w  #$0011,row_height_register.l

srun_a_selection_row_renderer_layout_selected:
        move.w  #$c510,d5
        move.w  #$0004,d6
        cmpi.w  #$0005,entry_count_offset(a0)
        bcc.s   srun_a_selection_row_renderer_row_count_ready
        move.w  entry_count_offset(a0),d6

srun_a_selection_row_renderer_row_count_ready:
        subq.w  #$01,d6

srun_a_selection_row_renderer_draw_row:
        movem.l d3,-(sp)
        lea.l   row_resource_base,a2
        mulu.w  row_width_register.l,d3
        adda.l  d3,a2
        bsr.w   row_renderer
        movem.l (sp)+,d3
        addq.w  #$01,d3
        cmp.w   entry_count_offset(a0),d3
        bcs.s   srun_a_selection_row_renderer_row_index_ready
        clr.w   d3

srun_a_selection_row_renderer_row_index_ready:
        dbra    d6,srun_a_selection_row_renderer_draw_row
        rts

srun_a_selection_row_renderer_7ca4_end:
        ifne    srun_a_selection_row_renderer_7ca4_end-$00ff7d22
        fail    "SRUN_A selection-row renderer size/layout changed"
        endif
