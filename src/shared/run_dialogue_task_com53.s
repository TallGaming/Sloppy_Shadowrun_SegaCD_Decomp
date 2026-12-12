; Process dialogue words for COM_53.P, COM_54.P, COM_74.P at +$1092.
; The producer sets +$30 to the script in Word RAM. Negative words consume
; buffered glyphs. Positive control words change pages or update two slots.
; The task keeps its next entry in +$02 across scheduler calls.

        org     $00ff1092

mode                    equ $00ffba48
input_flags             equ $00ffb9f9
script_nibble           equ $00ffb9bc
window_fields           equ $00ffc3ac
pending_marks           equ $00ffbea0
active_slots            equ $00ffbe9e
requested_id            equ $00ffc7a6
chosen_slot             equ $00ffc7a8
saved_ids               equ $00ffc7b2
reset_page              equ $00ff1768
wait_tick               equ $00ff36ee
wait_count              equ $00ff36d6
append_word             equ $00ff3c7c
submit_run              equ $00ff39ee
prepare_prompt          equ $00ff1716
clear_prompt            equ $00ff17a0
close_slots             equ $00ff7fb4
finish_task             equ $00ff36ac
prepare_slot            equ $00ff14be
start_slot              equ $00ff14e0
alternate_slot          equ $00ff80b4

run_dialogue_task:
        bsr.w   reset_page
        move.l  #$204400,$3c(a0)
        clr.w   $28(a0)
        move.w  #3,$26(a0)
        move.w  $00ffb22c.l,$2a(a0)
        move.b  #$ff,$2c(a0)
        move.w  #$c986,window_fields.l
        move.b  #$20,window_fields+2.l
        move.b  #6,window_fields+3.l
        move.w  #$e4c0,window_fields+4.l
        move.w  #$8003,d0
        cmpi.w  #1,mode.l
        beq.b   .save_word
        move.w  #$9403,d0
.save_word:
        move.w  d0,$1a(a0)
        clr.w   $1c(a0)
.begin:
        bsr.w   wait_tick
.resume:
        move.l  #.read,$02(a0)
.read:
        movea.l $30(a0),a1
.next:
        move.w  (a1)+,d0
        bmi.w   .glyph
        move.w  d0,d1
        lsr.w   #8,d1
        cmpi.b  #$21,d1
        beq.w   .slot
        cmpi.b  #$0d,d1
        beq.w   .newline
        cmpi.b  #$24,d1
        beq.w   .page
        cmpi.b  #$23,d1
        beq.w   .end_text
        cmpi.b  #$63,d1
        beq.w   .set_nibble
        bne.b   .next
.set_nibble:
        andi.w  #$ff,d0
        lsr.w   #4,d0
        move.b  d0,script_nibble.l
        bra.b   .next

; Queue the opening word once. Input bit 6 cancels the glyph delay.
.glyph:
        move.l  a1,$30(a0)
        tst.w   $1c(a0)
        bne.b   .check_speed
        move.w  #1,$1c(a0)
        move.w  $1a(a0),d0
        bsr.w   append_word
        bsr.w   wait_tick
.check_speed:
        btst    #6,input_flags.l
        beq.b   .buffer
        clr.w   $2a(a0)
.buffer:
        movea.l $3c(a0),a1
        addi.l  #$80,$3c(a0)
        move.w  $28(a0),d0
        move.w  #$9800,d1
        add.w   d1,d0
        addi.w  #$80,$28(a0)
        andi.w  #$1f80,$28(a0)
        move.w  #$40,d1
        tst.w   $2a(a0)
        bne.b   .timed

; With zero delay, group consecutive glyphs into one request.
        movea.l $30(a0),a2
.scan:
        tst.w   (a2)+
        bpl.b   .flush
        addi.w  #$40,d1
        addi.w  #$80,$28(a0)
        andi.w  #$1f80,$28(a0)
        addi.l  #$80,$3c(a0)
        bra.b   .scan
.flush:
        subq.l  #2,a2
        move.l  a2,$30(a0)
        bsr.w   submit_run
        bra.w   .resume
.timed:
        bsr.w   submit_run
        move.w  $2a(a0),d0
        bsr.w   wait_count
        btst    #6,input_flags.l
        beq.b   .delay
        clr.w   $2a(a0)
.delay:
        bsr.w   wait_tick
        bra.w   .resume

.newline:
        move.l  a1,$30(a0)
        move.w  $28(a0),d0
        andi.w  #$780,d0
        beq.w   .resume
        andi.w  #$1800,$28(a0)
        addi.w  #$800,$28(a0)
        andi.w  #$1800,$28(a0)
        bra.w   .resume

; Bit 6 advances the page. Bit 4 takes the close path.
.page:
        move.l  a1,$30(a0)
        move.w  $00ffb22c.l,$2a(a0)
        bsr.w   prepare_prompt
        bsr.w   wait_tick
        move.b  input_flags.l,d0
        btst    #6,d0
        bne.b   .advance
        btst    #4,d0
        bne.w   .cancel
        rts
.advance:
        move.b  #0,$2d(a0)
        bsr.w   clear_prompt
        bsr.w   wait_tick
        move.b  #$ff,$2c(a0)
        bsr.w   reset_page
        bsr.w   wait_tick
        move.w  #3,$26(a0)
        clr.w   $28(a0)
        bra.w   .resume
.end_text:
        bsr.w   wait_tick
        move.b  input_flags.l,d0
        btst    #6,d0
        bne.b   .close
        btst    #4,d0
        bne.w   .cancel
        rts
.cancel:
        move.b  #0,$2d(a0)
.close:
        move.w  #$8103,d0
        bsr.w   append_word
        bsr.w   wait_tick
        bsr.w   close_slots
        bsr.w   wait_tick
        move.l  pending_marks.l,d0
        add.l   pending_marks+4.l,d0
        beq.b   .release
        rts
.release:
        move.w  #$ffff,window_fields+6.l
        bsr.w   $00ff01ba
        bra.w   finish_task

; $21 supplies the requested ID and a slot number. Compare the full
; saved ID first, then its high byte, before replacing an active slot.
.slot:
        cmpi.w  #1,mode.l
        beq.w   alternate_slot
        move.w  (a1)+,requested_id.l
        move.w  (a1)+,d0
        andi.w  #1,d0
        move.w  d0,chosen_slot.l
        move.l  a1,$30(a0)
        cmpi.b  #$ff,requested_id.l
        beq.w   .remove
        move.w  chosen_slot.l,d0
        btst    d0,active_slots.l
        beq.w   .new_slot
        lsl.w   #1,d0
        lea     saved_ids.l,a2
        move.w  (a2,d0.w),d0
        cmp.w   requested_id.l,d0
        beq.w   .same_id
        lsr.w   #8,d0
        cmp.b   requested_id.l,d0
        beq.w   .same_group
        move.w  chosen_slot.l,d0
        lea     pending_marks.l,a2
        move.b  #2,(a2,d0.w)
        bsr.w   wait_tick
        move.w  chosen_slot.l,d0
        lea     pending_marks.l,a2
        tst.b   (a2,d0.w)
        beq.b   .replace
        rts
.replace:
        bsr.w   prepare_slot
        bsr.w   wait_tick
        bsr.w   start_slot
        move.w  chosen_slot.l,d0
        eori.w  #1,d0
        btst    d0,active_slots.l
        beq.w   .wait_slots
        lea     pending_marks.l,a2
        move.b  #3,(a2,d0.w)
        bra.w   .wait_slots

; The original group update uses a word store in the mark table.
.same_group:
        bsr.w   prepare_slot
        bsr.w   wait_tick
        move.w  chosen_slot.l,d0
        lea     pending_marks.l,a2
        move.w  #5,(a2,d0.w)
        eori.w  #1,d0
        btst    d0,active_slots.l
        beq.b   .skip_wait
        lea     pending_marks.l,a2
        move.b  #3,(a2,d0.w)
        bra.w   .wait_slots
.skip_wait:
        bra.w   .commit_id
.same_id:
        move.w  chosen_slot.l,d0
        lea     pending_marks.l,a2
        move.b  #4,(a2,d0.w)
        eori.w  #1,d0
        btst    d0,active_slots.l
        beq.w   .wait_slots
        lea     pending_marks.l,a2
        move.b  #3,(a2,d0.w)
        bra.w   .wait_slots
.new_slot:
        bsr.w   prepare_slot
        bsr.w   wait_tick
        bsr.w   start_slot
        move.w  chosen_slot.l,d0
        eori.w  #1,d0
        btst    d0,active_slots.l
        beq.w   .wait_slots
        lea     pending_marks.l,a2
        move.b  #3,(a2,d0.w)
        bra.w   .wait_slots
.wait_slots:
        bsr.w   wait_tick
        move.w  pending_marks.l,d0
        beq.b   .commit_id
        rts
.commit_id:
        lea     saved_ids.l,a2
        move.w  chosen_slot.l,d0
        lsl.w   #1,d0
        move.w  requested_id.l,(a2,d0.w)
        bra.w   .resume

; An ID with high byte $FF removes the selected slot if it is active.
.remove:
        move.w  chosen_slot.l,d0
        btst    d0,active_slots.l
        beq.w   .other_only
        move.w  chosen_slot.l,d0
        lea     pending_marks.l,a2
        move.b  #2,(a2,d0.w)
        eori.w  #1,d0
        btst    d0,active_slots.l
        beq.w   .wait_remove
        lea     pending_marks.l,a2
        move.b  #3,(a2,d0.w)
        bra.w   .wait_remove
.other_only:
        move.w  chosen_slot.l,d0
        eori.w  #1,d0
        btst    d0,active_slots.l
        beq.b   .commit_remove
        lea     pending_marks.l,a2
        move.b  #3,(a2,d0.w)
        bra.w   .wait_remove
.wait_remove:
        bsr.w   wait_tick
        move.w  pending_marks.l,d0
        beq.b   .commit_remove
        rts
.commit_remove:
        lea     saved_ids.l,a2
        move.w  chosen_slot.l,d0
        lsl.w   #1,d0
        move.w  requested_id.l,(a2,d0.w)
        bra.w   .resume
