; Choose one of three record rows for COM_42.P, COM_43.P, COM_44.P.
; The script handler registers this task at +$29EE. Clear the
; script wait flag on exit so the dispatcher can fetch another command.

        org     $00ff29ee

request_flags           equ $00ffb952
buffer_request          equ $00ffb958
source_offset           equ $00ffb960
script_wait             equ $00ffba14
window_width            equ $00ffc38e
window_height           equ $00ffc390
confirm_flags           equ $00ffb9f9
direction_flags         equ $00ffb9fa
selected_row            equ $00ffc71c
wait_tick               equ $00ff36ee
submit_window           equ $00ff39ee
queue_word              equ $00ff3c7c
show_cursor             equ $00ff2b62
hide_cursor             equ $00ff2b78
signal_event            equ $00ff94e6
finish_task             equ $00ff36ac
saved_row               equ $00ffc74e
check_records           equ $00ff2b94

choose_record_row:
        move.w  #0,$00ffc388.l
        bsr.w   check_records
        bcc.b   .build_list
        move.w  #1,selected_row.l
        clr.b   script_wait.l
        bra.w   finish_task

; Each $700-byte record supplies nine words after its presence flag.
; For an empty row, copy the default text from the task instead.
.build_list:
        bsr.w   wait_tick
        lea     $0020a400.l,a2
        clr.l   d0
        move.w  $0a(a0),d0
        addi.l  #$00210002,d0
        movea.l d0,a3
        move.w  #2,d4
.row:
        movea.l $0e(a0),a4
        tst.w   (a2)
        beq.b   .copy
        movea.l a2,a4
        addq.l  #2,a4
.copy:
        move.w  #8,d5
.word:
        move.w  (a4)+,(a3)+
        dbra    d5,.word
        move.w  #$0d0a,(a3)+
        adda.l  #$700,a2
        dbra    d4,.row

; Request a nine-column, three-row window and restore the last row.
        move.w  $0a(a0),source_offset.l
        move.l  #$84400,buffer_request.l
        bset    #1,request_flags.l
        bsr.w   wait_tick
        move.w  #9,window_width.l
        move.w  #3,d0
        move.w  d0,window_height.l
        move.w  #$6c0,d1
        lea     $00204400.l,a1
        move.w  #$9800,d0
        bsr.w   submit_window
        bsr.w   wait_tick
        move.b  #$12,$00ffc396.l
        move.b  #6,$00ffc397.l
        move.w  #$c894,$00ffc394.l
        move.w  #$e4c0,$00ffc398.l
        move.w  #$8000,d0
        bsr.w   queue_word
        move.w  saved_row.l,selected_row.l
        bsr.w   show_cursor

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
        move.w  selected_row.l,saved_row.l
        move.w  #$8100,d0
        bsr.w   queue_word
        bsr.w   wait_tick
        clr.w   selected_row.l
        clr.b   script_wait.l
        bra.w   finish_task
