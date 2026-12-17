; Run display phase two and restore the saved caller when the poll succeeds.
; COM_11.P [$93d8,$9422)  |  74 bytes  |  entry evidence +$939e
; A0 points to the task record. Calls use the COM_11 RAM layout.

        org      $00ff93d8

default_frame                  equ     $0021ac12
yield_record                   equ     $00ff3cea
tick_record_frame              equ     $00ff3e98
set_actor_frame                equ     $00ff4f7c
set_direction_callback         equ     $00ff9422
select_actor_display           equ     $00ff946e

wait_actor_display_change_com11:
        ; Save the BSR return address in the record for a later scheduler tick.
        movem.l  (a7)+,d0
        move.l   d0,$38(a0)

        ; Read a longword from code memory using absolute long addressing.
        move.l   .phase_two.l,$2(a0)

.phase_two:
        move.b   #$2,$3c(a0)
        bsr.w    set_actor_frame
        bsr.w    yield_record
        bsr.w    set_direction_callback
        bsr.w    yield_record
        bsr.w    tick_record_frame
        bcs.b    .restore_caller
        rts

.restore_caller:
        bsr.w    select_actor_display
        move.l   default_frame.l,$34(a0)
        move.w   #$100,$22(a0)
        movea.l  $38(a0),a2
        move.l   a2,$2(a0)
        jmp      (a2)
