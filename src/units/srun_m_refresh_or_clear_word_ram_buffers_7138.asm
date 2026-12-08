; Shadowrun Sega CD -- refresh or clear Word RAM buffers in SRUN_M.PRG
;
; Canonical [0x7138,0x720C), runtime $00FF7138-$00FF720C.
; Called by refresh_then_resume_continuation. Each state word selects either
; a refresh path or a $1200-byte clear in Word RAM. State and service names
; describe observed use only; the exact fields and service meanings are open.

        org     $00ff7138

first_buffer_state      equ     $00ffcf50 ; first path selector/status word
second_buffer_state     equ     $00ffcf52 ; second path selector/status word
request_selector        equ     $00ffc3ae ; first refresh pass selector
request_result          equ     $00ffc3b0 ; nonzero marks first refresh result
request_flags           equ     $00ffc353 ; bit 6 is set before each service
request_word            equ     $00ffc422 ; request value set to $ffff
first_word_ram_buffer   equ     $0020a400 ; first $1200-byte clear destination
second_word_ram_buffer  equ     $00230000 ; second $1200-byte clear destination
first_source            equ     $00ff8124 ; overlay-local first service input
first_destination       equ     $00ff8764 ; overlay-local first service output
second_source           equ     $00ff8770 ; overlay-local second service input
prepare_request         equ     $00ff05f6 ; overlay-local request service
process_request         equ     $00ff58d2 ; overlay-local request service
finish_request          equ     $00ff01fc ; overlay-local request service
transfer_service        equ     $00fffdae ; transfer service, carry is checked

refresh_or_clear_word_ram_buffers:
        tst.w   first_buffer_state.l
        bne.b   .clear_first

        ; Submit the first request with selector zero.
        move.w  #0,request_selector.l
        bset.b  #6,request_flags.l
        move.w  #$ffff,request_word.l
        jsr     prepare_request.l
        bsr.w   process_request
        jsr     finish_request.l

        ; Submit the second request with selector three.
        move.w  #3,request_selector.l
        bset.b  #6,request_flags.l
        move.w  #$ffff,request_word.l
        jsr     prepare_request.l
        bsr.w   process_request
        jsr     finish_request.l
        tst.w   request_result.l
        beq.b   .second_buffer
        move.w  #2,first_buffer_state.l
        bra.b   .second_buffer

.clear_first:
        ; Clear $480 longwords at Word RAM $20A400.
        lea.l   first_word_ram_buffer.l,a1
        move.w  #$047f,d0
.clear_first_loop:
        clr.l   (a1)+
        dbra    d0,.clear_first_loop

.second_buffer:
        tst.w   second_buffer_state.l
        bne.b   .clear_second

        ; Run both transfers and preserve the caller's task-record pointer.
        movem.l a0,-(a7)
        move.w  #0,d0
        lea.l   first_source.l,a0
        lea.l   first_destination.l,a1
        jsr     transfer_service.l
        move.w  #3,d0
        lea.l   second_source.l,a0
        lea.l   second_word_ram_buffer.l,a1
        jsr     transfer_service.l
        movem.l (a7)+,a0
        bcc.b   .done
        move.w  #2,second_buffer_state.l
        bra.b   .done

.clear_second:
        ; Clear $480 longwords at Word RAM $230000.
        lea.l   second_word_ram_buffer.l,a1
        move.w  #$047f,d0
.clear_second_loop:
        clr.l   (a1)+
        dbra    d0,.clear_second_loop
.done:
        rts

refresh_or_clear_word_ram_buffers_end:
        ifne    refresh_or_clear_word_ram_buffers_end-$00ff720c
        fail    "SRUN_M Word RAM refresh helper size changed"
        endif
