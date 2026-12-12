; SRUN_M.PRG +$18C8 | 1 mapped registration(s).
; Read dialogue words through the cursor at +$3C. Negative words carry glyphs.
; Dispatch control bytes for line breaks, page waits and termination.

        org     $00ff18c8

commit_state             equ     $00ff04f2
prepare_page             equ     $00ff1b74
reset_page               equ     $00ff1bc6
clear_page               equ     $00ff1bfc
end_text                 equ     $00ff5184
close_text               equ     $00ff5186
special_scene            equ     $00ff518a
finish_task              equ     $00ff52f2
delay_tick               equ     $00ff531c
wait_tick                equ     $00ff5334
submit_run               equ     $00ff561a
queue_word               equ     $00ff58ea
scene_variant            equ     $00ffbd08
scene_index              equ     $00ffbd22
dialogue_state           equ     $00ffbd2c
input_state              equ     $00ffc3bc
input_edges              equ     $00ffc3f9
scene_mode               equ     $00ffc448
text_base                equ     $00ffc8a0
text_offset              equ     $00ffc8a4
text_column              equ     $00ffcdac
text_row                 equ     $00ffcdae
text_position            equ     $00ffcdb0
text_result              equ     $00ffcdb2
exit_flag                equ     $00ffce2c

interpret_dialogue_words:
        bsr.w   reset_page
        bsr.w   wait_tick
        move.l  #$204400,$3c(a0)
        clr.w   $28(a0)
        move.w  #$3,$26(a0)
        move.w  dialogue_state.l,$2a(a0)
        move.b  #$ff,$2c(a0)
        cmpi.w  #$2,scene_mode.l
        bne.b   initialize_text
        cmpi.w  #$4,scene_index.l
        bne.b   initialize_text
        tst.w   scene_variant.l
        bne.b   initialize_text
        jmp     special_scene.l

initialize_text:
        move.w  #$c986,text_column.l
        move.w  #$2006,text_row.l
        move.w  #$e4c0,text_position.l
        move.w  #$8003,d0
        cmpi.w  #$1,scene_mode.l
        beq.b   save_position
        move.w  #$8003,d0
        bsr.w   queue_word
        move.w  #$1,$1c(a0)
        bra.b   begin_text

save_position:
        move.w  d0,$1a(a0)
        clr.w   $1c(a0)

begin_text:
        bsr.w   wait_tick

set_resume:
        move.l  #resume_text,$2(a0)

resume_text:
        movea.l $30(a0),a1

read_word:
        move.w  (a1)+,d0
        bmi.w   glyph_word
        move.w  d0,d1
        lsr.w   #$8,d1
        cmpi.b  #$21,d1
        beq.w   end_marker
        cmpi.b  #$d,d1
        beq.w   line_break
        cmpi.b  #$24,d1
        beq.w   page_break
        cmpi.b  #$23,d1
        beq.w   wait_for_input
        cmpi.b  #$63,d1
        beq.w   set_attribute
        bne.b   read_word

set_attribute:
        andi.w  #$ff,d0
        lsr.w   #$4,d0
        move.b  d0,input_state.l
        bra.b   read_word

glyph_word:
        move.l  a1,$30(a0)
        tst.w   $1c(a0)
        bne.b   check_skip
        move.w  #$1,$1c(a0)
        move.w  $1a(a0),d0
        bsr.w   queue_word
        bsr.w   wait_tick

check_skip:
        btst.b  #$6,input_edges.l
        beq.b   prepare_run
        clr.w   $2a(a0)

prepare_run:
        movea.l $3c(a0),a1
        addi.l  #$80,$3c(a0)
        move.w  $28(a0),d0
        move.w  #$9800,d1
        add.w   d1,d0
        addi.w  #$80,$28(a0)
        andi.w  #$1f80,$28(a0)
        move.w  #$40,d1
        tst.w   $2a(a0)
        bne.b   emit_single
        movea.l $30(a0),a2

scan_glyphs:
        tst.w   (a2)+
        bpl.b   emit_run
        addi.w  #$40,d1
        addi.w  #$80,$28(a0)
        andi.w  #$1f80,$28(a0)
        addi.l  #$80,$3c(a0)
        bra.b   scan_glyphs

emit_run:
        subq.l  #$2,a2
        move.l  a2,$30(a0)
        bsr.w   submit_run
        bra.w   set_resume

emit_single:
        bsr.w   submit_run
        move.w  $2a(a0),d0
        bsr.w   delay_tick
        btst.b  #$6,input_edges.l
        beq.b   yield_glyph
        clr.w   $2a(a0)

yield_glyph:
        bsr.w   wait_tick
        bra.w   set_resume

line_break:
        move.l  a1,$30(a0)
        move.w  $28(a0),d0
        andi.w  #$780,d0
        beq.w   set_resume
        andi.w  #$1800,$28(a0)
        addi.w  #$800,$28(a0)
        andi.w  #$1800,$28(a0)
        bra.w   set_resume

page_break:
        move.l  a1,$30(a0)
        move.w  dialogue_state.l,$2a(a0)
        bsr.w   prepare_page
        bsr.w   wait_tick
        move.b  input_edges.l,d0
        btst.l  #$6,d0
        bne.b   advance_page
        rts

advance_page:
        move.b  #$0,$2d(a0)
        bsr.w   clear_page
        bsr.w   wait_tick
        move.b  #$ff,$2c(a0)
        bsr.w   reset_page
        bsr.w   wait_tick
        move.w  #$3,$26(a0)
        clr.w   $28(a0)
        bra.w   set_resume

wait_for_input:
        bsr.w   wait_tick
        move.b  input_edges.l,d0
        btst.l  #$6,d0
        bne.b   finish_input
        btst.l  #$4,d0
        bne.b   mark_exit
        rts

mark_exit:
        move.w  #$ffff,exit_flag.l

finish_input:
        move.w  #$8103,d0
        bsr.w   queue_word
        bsr.w   wait_tick
        bsr.w   close_text
        bsr.w   wait_tick
        move.l  text_base.l,d0
        add.l   text_offset.l,d0
        beq.b   store_result
        rts

store_result:
        move.w  #$ffff,text_result.l
        bsr.w   commit_state
        bra.w   finish_task

end_marker:
        jmp     end_text.l
