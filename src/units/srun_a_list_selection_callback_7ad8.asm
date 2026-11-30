; Shadowrun Sega CD -- SRUN_A list-selection callback at +0x7AD8
;
; Canonical [0x7AD8,0x7C30), runtime $00FF7AD8-$00FF7C30. Local callers at
; +0x6C64 and +0x788A initialize the list fields, render the current rows,
; and enter this callback. It saves the BSR continuation in A0+$38, sets the
; overlay mode byte at $FFCFFA, and installs the internal poll entry at
; +0x7AF0 in A0+$02. The poll path checks bits 6 and 4 of $FFC3F9 for two
; separate exit transitions through preserved helper +0x4D22, and bits 0 and
; 1 of $FFC3FA for opposing list movement. Movement updates A0+$40/$42/$4A,
; calling the existing row entries at +0x7CA4/+0x7CAA and the preserved
; command helpers at +0x7C30/+0x7C42. Exit paths restore the saved continuation
; to A0+$02 and jump through it. The local callers, callback contract, list
; fields and overlay row/command helpers support inferred game-specific
; ownership; input-bit and row meanings remain unassigned. Helper bodies
; remain outside this source. Runtime behavior is unobserved.
;
; Exact bytes and the complete aligned instruction signature each occur once
; across the 46 hash-verified executable-bearing files.

        org     $00ff7ad8

callback_return_offset  equ     $38
callback_entry_offset   equ     $02
list_cursor_offset      equ     $40
list_count_offset       equ     $42
window_cursor_offset    equ     $4a
overlay_mode_byte       equ     $00ffcffa
primary_input_byte      equ     $00ffc3f9
secondary_input_byte    equ     $00ffc3fa
selection_row_renderer  equ     $00ff7ca4
selection_row_alt_entry equ     $00ff7caa
selection_command_one   equ     $00ff7c30
selection_command_two   equ     $00ff7c42
selection_state_helper  equ     $00ff4d22
selection_poll_entry    equ     $00ff7af0

srun_a_list_selection_callback_7ad8:
        movem.l (sp)+,d0
        move.l  d0,callback_return_offset(a0)
        move.b  #$03,overlay_mode_byte.l
        move.l  #selection_poll_entry,callback_entry_offset(a0)

srun_a_list_selection_callback_poll:
        move.b  primary_input_byte.l,d0
        btst    #$06,d0
        bne.w   srun_a_list_selection_callback_exit_first
        btst    #$04,d0
        bne.w   srun_a_list_selection_callback_exit_second
        move.b  secondary_input_byte.l,d0
        btst    #$00,d0
        bne.b   srun_a_list_selection_callback_move_first
        btst    #$01,d0
        bne.b   srun_a_list_selection_callback_move_second
        rts

srun_a_list_selection_callback_move_first:
        move.w  window_cursor_offset(a0),d0
        subq.w  #$01,d0
        bpl.b   srun_a_list_selection_callback_move_first_window
        cmpi.w  #$0005,list_count_offset(a0)
        bcs.w   srun_a_list_selection_callback_move_first_short_list
        move.w  list_cursor_offset(a0),d0
        subq.w  #$01,d0
        bpl.b   srun_a_list_selection_callback_update_first_cursor
        rts

srun_a_list_selection_callback_update_first_cursor:
        move.w  d0,list_cursor_offset(a0)
        bsr.w   selection_row_renderer
        bra.b   srun_a_list_selection_callback_finish_first_move

srun_a_list_selection_callback_move_first_window:
        bsr.w   selection_command_two
        subq.w  #$01,window_cursor_offset(a0)
        move.w  list_cursor_offset(a0),d0
        subq.w  #$01,d0
        bpl.b   srun_a_list_selection_callback_store_first_cursor
        move.w  list_count_offset(a0),d0
        subq.w  #$01,d0

srun_a_list_selection_callback_store_first_cursor:
        move.w  d0,list_cursor_offset(a0)
        bra.b   srun_a_list_selection_callback_finish_first_move

srun_a_list_selection_callback_move_first_short_list:
        bsr.w   selection_command_two
        move.w  list_cursor_offset(a0),d0
        subq.w  #$01,d0
        bpl.b   srun_a_list_selection_callback_store_first_short_cursor
        move.w  list_count_offset(a0),d0
        subq.w  #$01,d0

srun_a_list_selection_callback_store_first_short_cursor:
        move.w  d0,list_cursor_offset(a0)
        move.w  d0,window_cursor_offset(a0)

srun_a_list_selection_callback_finish_first_move:
        bsr.w   selection_command_one
        move.w  #$0001,d0
        bra.w   selection_state_helper

srun_a_list_selection_callback_move_second:
        cmpi.w  #$0005,list_count_offset(a0)
        bcs.w   srun_a_list_selection_callback_move_second_short_list
        move.w  window_cursor_offset(a0),d0
        addq.w  #$01,d0
        cmpi.w  #$0004,d0
        bcs.b   srun_a_list_selection_callback_move_second_window
        move.w  list_cursor_offset(a0),d0
        addq.w  #$01,d0
        cmp.w   list_count_offset(a0),d0
        bne.b   srun_a_list_selection_callback_update_second_cursor
        rts

srun_a_list_selection_callback_update_second_cursor:
        move.w  d0,list_cursor_offset(a0)
        bsr.w   selection_row_alt_entry
        bra.b   srun_a_list_selection_callback_finish_second_move

srun_a_list_selection_callback_move_second_window:
        bsr.w   selection_command_two
        addq.w  #$01,window_cursor_offset(a0)
        move.w  list_cursor_offset(a0),d0
        addq.w  #$01,d0
        cmp.w   list_count_offset(a0),d0
        bne.b   srun_a_list_selection_callback_store_second_cursor
        clr.w   d0

srun_a_list_selection_callback_store_second_cursor:
        move.w  d0,list_cursor_offset(a0)
        bra.b   srun_a_list_selection_callback_finish_second_move

srun_a_list_selection_callback_move_second_short_list:
        bsr.w   selection_command_two
        move.w  list_cursor_offset(a0),d0
        addq.w  #$01,d0
        cmp.w   list_count_offset(a0),d0
        bne.b   srun_a_list_selection_callback_store_second_short_cursor
        clr.w   d0

srun_a_list_selection_callback_store_second_short_cursor:
        move.w  d0,list_cursor_offset(a0)
        move.w  d0,window_cursor_offset(a0)

srun_a_list_selection_callback_finish_second_move:
        bsr.w   selection_command_one
        move.w  #$0001,d0
        bra.w   selection_state_helper

srun_a_list_selection_callback_exit_first:
        move.w  #$0002,d0
        bsr.w   selection_state_helper
        move.b  #$02,overlay_mode_byte.l
        clr.b   $2d(a0)
        movea.l callback_return_offset(a0),a2
        move.l  a2,callback_entry_offset(a0)
        jmp     (a2)

srun_a_list_selection_callback_exit_second:
        move.w  #$0003,d0
        bsr.w   selection_state_helper
        move.b  #$02,overlay_mode_byte.l
        move.b  #$ff,$2d(a0)
        movea.l callback_return_offset(a0),a2
        move.l  a2,callback_entry_offset(a0)
        jmp     (a2)

srun_a_list_selection_callback_7ad8_end:
        ifne    srun_a_list_selection_callback_7ad8_end-$00ff7c30
        fail    "SRUN_A list-selection callback size/layout changed"
        endif
