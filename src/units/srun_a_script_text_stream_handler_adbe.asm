; Shadowrun Sega CD -- SRUN_A.P script-text stream handler at +0xADBE
;
; Canonical [0xADBE,0xAE7A), runtime $00FFADBE-$00FFAE7A. The direct caller
; at +0xABFE sets A1 to the local stream at $FFAF40 and enters this routine.
; The entry pops and saves the caller continuation in A0+$38, keeps the
; stream start/current pointers in A0+$34/$3C, and initializes the glyph
; buffer at $00237840. Ordinary stream bytes become $A001-based words in
; that buffer and pass through the existing local display helpers. Control
; bytes $26/$25/$21 select the preserved page-copy helper, continuation
; return, or stream restart paths. The local stream address, glyph buffer,
; overlay state fields and callback contract support inferred game-specific
; ownership. Token meanings and displayed text remain unassigned. Runtime
; behavior is unobserved; all helper bodies remain outside this source.
;
; Exact bytes and the complete aligned instruction signature each occur once
; across the 46 hash-verified executable-bearing files.

        org     $00ffadbe

glyph_buffer_base       equ     $00237840
stream_start_offset     equ     $0034
stream_return_offset    equ     $0038
stream_cursor_offset    equ     $003c
glyph_buffer_offset     equ     $0028
stream_mode_offset      equ     $0026
clear_glyph_buffer      equ     $00ffae7a
copy_glyph_page         equ     $00ffae92
wait_helper             equ     $00ff3250
display_command_helper  equ     $00ff42dc
stream_mode_helper      equ     $00ff3246

srun_a_script_text_stream_handler_adbe:
        movem.l (sp)+,d0
        move.l  d0,stream_return_offset(a0)
        move.l  a1,stream_cursor_offset(a0)
        move.l  a1,stream_start_offset(a0)
        move.l  #glyph_buffer_base,glyph_buffer_offset(a0)
        move.w  #$0001,stream_mode_offset(a0)
        bsr.w   clear_glyph_buffer

srun_a_script_text_stream_handler_wait:
        bsr.w   wait_helper

srun_a_script_text_stream_handler_read:
        movea.l stream_cursor_offset(a0),a2
        movea.l glyph_buffer_offset(a0),a3
        move.b  (a2)+,d0
        cmpi.b  #$26,d0
        beq.w   srun_a_script_text_stream_handler_page
        cmpi.b  #$25,d0
        beq.w   srun_a_script_text_stream_handler_return
        cmpi.b  #$21,d0
        beq.w   srun_a_script_text_stream_handler_restart
        andi.w  #$00ff,d0
        addi.w  #$a001,d0
        move.w  d0,(a3)+
        move.l  a2,stream_cursor_offset(a0)
        move.l  a3,glyph_buffer_offset(a0)
        move.w  #$9000,d0
        bsr.w   display_command_helper
        move.w  stream_mode_offset(a0),d0
        bsr.w   stream_mode_helper
        bsr.w   wait_helper
        bra.s   srun_a_script_text_stream_handler_read

srun_a_script_text_stream_handler_page:
        move.l  a2,stream_cursor_offset(a0)
        move.l  a3,glyph_buffer_offset(a0)
        bsr.w   copy_glyph_page
        move.w  #$9000,d0
        bsr.w   display_command_helper
        bsr.w   wait_helper
        move.l  #glyph_buffer_base,glyph_buffer_offset(a0)
        move.w  #$0008,d0
        bsr.w   stream_mode_helper
        bsr.w   wait_helper
        bra.s   srun_a_script_text_stream_handler_wait

srun_a_script_text_stream_handler_return:
        movea.l stream_return_offset(a0),a2
        move.l  a2,$02(a0)
        jmp     (a2)

srun_a_script_text_stream_handler_restart:
        move.l  stream_start_offset(a0),d0
        move.l  d0,stream_cursor_offset(a0)
        move.l  #glyph_buffer_base,glyph_buffer_offset(a0)
        bra.w   srun_a_script_text_stream_handler_read

srun_a_script_text_stream_handler_adbe_end:
        ifne    srun_a_script_text_stream_handler_adbe_end-$00ffae7a
        fail    "SRUN_A script-text stream handler size/layout changed"
        endif
