; Shadowrun Sega CD -- SRUN_M.PRG state-grid renderer at +0x3B2C
;
; Canonical [0x3B2C,0x3BF0), runtime $00FF3B2C-$00FF3BF0 (196 bytes).
; Three local state-update paths at +0x3AF8, +0x3B10 and +0x3B28 branch to
; this entry. The routine derives two position words from A0+$0A/A0+$0E and
; stores them at $FFCE5C/$FFCE5E. It selects one of three local 8-byte record
; tables at +0x3BF0/+0x3C46/+0x3CA6 from the object state/index fields, stores
; the first record cursor at $FFCE60, then chooses one of three local 8-byte
; secondary tables at +0x3C0E/+0x3C46/+0x3CA6 for $FFCE64, and calls preserved
; renderer +0x58EA with command $9C00 or $9C01. The local state paths and record
; tables support inferred game-specific ownership; record meanings are not
; assigned. Table data and renderer helper remain outside this enrollment.
; Runtime behavior is unobserved.
;
; The complete CFG ends at RTS +0x3BEE; +0x3BF0 starts a separately referenced
; local record table. Exact bytes and the complete aligned instruction
; signature each occur once across the 46 hash-verified executable-bearing
; files.

        org     $00ff3b2c

state_grid_position_a      equ     $0a
state_grid_position_b      equ     $0e
state_grid_mode             equ     $26
state_grid_table_index_a    equ     $28
state_grid_table_index_b    equ     $2a
state_grid_table_index_c    equ     $1e
state_grid_position_word_a  equ     $00ffce5c
state_grid_position_word_b  equ     $00ffce5e
state_grid_record_cursor_a  equ     $00ffce60
state_grid_record_cursor_b  equ     $00ffce64
state_grid_first_table      equ     $00ff3bf0
state_grid_second_default   equ     $00ff3c0e
state_grid_second_mode_one  equ     $00ff3c46
state_grid_second_mode_two  equ     $00ff3ca6
state_grid_render_helper    equ     $00ff58ea

srun_m_state_grid_renderer_3b2c:
        move.w  state_grid_position_a(a0),d0
        move.w  state_grid_position_b(a0),d1
        lsl.w   #1,d0
        lsl.w   #7,d1
        add.w   d1,d0
        addi.w  #$c000,d0
        move.w  d0,state_grid_position_word_a.l
        move.w  state_grid_mode(a0),d1
        mulu.w  #$000a,d1
        lea.l   state_grid_first_table.l,a1
        adda.w  d1,a1
        move.l  a1,state_grid_record_cursor_a.l
        move.w  #$9c00,d0
        bsr.w   state_grid_render_helper
        move.w  state_grid_position_a(a0),d0
        move.w  state_grid_position_b(a0),d1
        addq.w  #1,d0
        addq.w  #2,d1
        lsl.w   #1,d0
        lsl.w   #7,d1
        add.w   d1,d0
        addi.w  #$c000,d0
        move.w  d0,state_grid_position_word_b.l
        cmpi.w  #$0001,state_grid_mode(a0)
        beq.s   srun_m_state_grid_mode_a
        cmpi.w  #$0002,state_grid_mode(a0)
        beq.w   srun_m_state_grid_mode_b
        move.w  state_grid_table_index_a(a0),d1
        mulu.w  #$0008,d1
        lea.l   state_grid_second_default.l,a1
        adda.w  d1,a1
        move.l  a1,state_grid_record_cursor_b.l
        move.w  #$9c01,d0
        bsr.w   state_grid_render_helper
        rts

srun_m_state_grid_mode_a:
        move.w  state_grid_table_index_b(a0),d1
        mulu.w  #$0008,d1
        lea.l   state_grid_second_mode_one.l,a1
        adda.w  d1,a1
        move.l  a1,state_grid_record_cursor_b.l
        move.w  #$9c01,d0
        bsr.w   state_grid_render_helper
        rts

srun_m_state_grid_mode_b:
        move.w  state_grid_table_index_c(a0),d1
        mulu.w  #$0008,d1
        lea.l   state_grid_second_mode_two.l,a1
        adda.w  d1,a1
        move.l  a1,state_grid_record_cursor_b.l
        move.w  #$9c01,d0
        bsr.w   state_grid_render_helper
        rts

srun_m_state_grid_renderer_3b2c_end:
        ifne    srun_m_state_grid_renderer_3b2c_end-$00ff3bf0
        fail    "SRUN_M state-grid renderer size/layout changed"
        endif
