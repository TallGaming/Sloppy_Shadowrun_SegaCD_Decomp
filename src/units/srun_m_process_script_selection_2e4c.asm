; Run the script selection task for SRUN_M.PRG.
; The script handler registers this task at +$2E4C. Clear the
; script wait flag on exit so the dispatcher can fetch another command.

        org     $00ff2e4c

request_flags           equ $00ffc352
buffer_request          equ $00ffc358
source_offset           equ $00ffc360
script_wait             equ $00ffc414
window_width            equ $00ffcd8e
window_height           equ $00ffcd90
request_width           equ $00ffc35c
request_height          equ $00ffc35e
window_table            equ $00ffcd92
input_state             equ $00ffc3f8
selection_result        equ $00ffced4
wait_tick               equ $00ff5334
submit_window           equ $00ff561a
queue_word              equ $00ff58ea
show_cursor             equ $00ff304e
process_input           equ $00ff2f9a
finish_task             equ $00ff52f2

process_script_selection:
        move.w  $34(a0),source_offset.l
        move.l  #$84400,buffer_request.l
        bset    #1,request_flags.l
        bsr.w   wait_tick
        move.w  request_width.l,window_width.l
        move.w  request_height.l,window_height.l
        move.w  window_height.l,$42(a0)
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
        move.w  $44(a0),d2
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
        move.b  $45(a0),d0
        bsr.w   queue_word

; A zero enable word opens the window without accepting input.
; Otherwise validate the initial selection against the row count.
        tst.w   $50(a0)
        beq.b   .ready
        movea.l $52(a0),a1
        move.w  (a1),d0
        cmp.w   $42(a0),d0
        bcs.b   .initial
        clr.w   d0
.initial:
        move.w  d0,$40(a0)
        bsr.w   show_cursor
.ready:
        bsr.w   wait_tick
        tst.w   $50(a0)
        bne.b   .poll
        clr.b   script_wait.l
        bra.w   finish_task
.poll:
        bsr.w   wait_tick
        tst.b   input_state.l
        beq.b   .read
        rts
.read:
        bsr.w   wait_tick
        bsr.w   process_input
        tst.b   $2d(a0)
        bne.w   .alternate

; Only the normal path writes the selected row through the script pointer.
        movea.l $52(a0),a1
        move.w  $40(a0),(a1)
        clr.w   selection_result.l
        move.w  #$8100,d0
        move.b  $45(a0),d0
        bsr.w   queue_word
        bsr.w   wait_tick
        bsr.w   wait_tick
        move.b  #$ff,$2c(a0)
        bsr.w   wait_tick
        clr.b   script_wait.l
        bra.w   finish_task
.alternate:
        move.w  #$ffff,selection_result.l
        move.w  #$8100,d0
        move.b  $45(a0),d0
        bsr.w   queue_word
        bsr.w   wait_tick
        move.b  #$ff,$2c(a0)
        bsr.w   wait_tick
        clr.b   script_wait.l
        bra.w   finish_task
