; Run the script selection task for COM_42.P, COM_43.P, COM_44.P.
; The script handler registers this task at +$2C96. Clear the
; script wait flag on exit so the dispatcher can fetch another command.

        org     $00ff2c96

request_flags           equ $00ffb952
buffer_request          equ $00ffb958
source_offset           equ $00ffb960
script_wait             equ $00ffba14
window_width            equ $00ffc38e
window_height           equ $00ffc390
request_width           equ $00ffb95c
request_height          equ $00ffb95e
window_table            equ $00ffc392
confirm_flags           equ $00ffb9f9
direction_flags         equ $00ffb9fa
selected_row            equ $00ffc71c
wait_tick               equ $00ff36ee
submit_window           equ $00ff39ee
queue_word              equ $00ff3c7c
show_cursor             equ $00ff2e0e
hide_cursor             equ $00ff2e22
signal_event            equ $00ff94e6
finish_task             equ $00ff36ac

process_script_selection:
        move.w  $34(a0),source_offset.l
        move.l  #$84400,buffer_request.l
        bset    #1,request_flags.l
        bsr.w   wait_tick
        move.w  request_width.l,window_width.l
        move.w  request_height.l,window_height.l
        move.w  $0e(a0),d0
        andi.w  #$0fff,d0
        lsl.w   #5,d0
        move.w  window_width.l,d2
        move.w  window_height.l,d1
        mulu.w  d2,d1
        lsl.w   #6,d1
        lea     $00204400.l,a1
        bsr.w   submit_window
        bsr.w   wait_tick

; Fill the eight-byte descriptor for this slot. Store both dimensions
; in doubled units and queue the opening command with the slot byte.
        move.w  $08(a0),d2
        lsl.w   #3,d2
        lea     window_table.l,a1
        move.w  window_width.l,d0
        lsl.w   #1,d0
        move.b  d0,4(a1,d2.w)
        move.w  window_height.l,d5
        lsl.w   #1,d5
        move.b  d5,5(a1,d2.w)
        move.w  $0a(a0),2(a1,d2.w)
        move.w  $0e(a0),6(a1,d2.w)
        move.w  #$8000,d0
        move.b  $09(a0),d0
        bsr.w   queue_word

; A pointer of -1 suppresses selection. A null pointer allows selection
; without an initial value or a write to the caller's result word.
        cmpi.l  #$ffffffff,$3c(a0)
        beq.b   .ready
        clr.w   selected_row.l
        tst.l   $3c(a0)
        beq.b   .initial
        movea.l $3c(a0),a1
        move.w  (a1),selected_row.l
.initial:
        bsr.w   show_cursor
.ready:
        bsr.w   wait_tick
        cmpi.l  #$ffffffff,$3c(a0)
        bne.b   .poll
        clr.b   script_wait.l
        bra.w   finish_task

; Confirm takes priority. Stop at the first and last rows.
.poll:
        bsr.w   wait_tick
        btst    #6,confirm_flags.l
        bne.b   .confirm
        move.b  direction_flags.l,d0
        btst    #0,d0
        bne.b   .previous
        btst    #1,d0
        bne.b   .next
        rts
.previous:
        tst.w   selected_row.l
        beq.b   .first
        bsr.w   hide_cursor
        subq.w  #1,selected_row.l
        bsr.w   show_cursor
        move.w  #1,d0
        bsr.w   signal_event
.first:
        rts
.next:
        move.w  selected_row.l,d0
        addq.w  #1,d0
        cmp.w   window_height.l,d0
        beq.b   .last
        bsr.w   hide_cursor
        addq.w  #1,selected_row.l
        bsr.w   show_cursor
        move.w  #1,d0
        bsr.w   signal_event
.last:
        rts
.confirm:
        move.w  #2,d0
        bsr.w   signal_event
        tst.l   $3c(a0)
        beq.b   .finish
        movea.l $3c(a0),a1
        move.w  selected_row.l,(a1)
.finish:
        move.w  #$8100,d0
        move.b  $09(a0),d0
        bsr.w   queue_word
        bsr.w   wait_tick
        move.b  #$ff,$2c(a0)
        bsr.w   wait_tick
        clr.b   script_wait.l
        bra.w   finish_task
