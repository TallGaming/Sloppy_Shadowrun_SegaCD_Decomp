; Navigate a selected-record option list and resume the saved task.
; COM_10.P [0x74B2,0x7546); 148 bytes in 30 overlays.
; Entry +$00 saves the BSR return PC. Entries +$78 and +$86 handle the
; two input actions with an already saved continuation. List bounds and
; the effects of the external display helpers remain unproven.

        org     $00ff74b2

input_buttons          equ     $00ffc3f9
input_directions       equ     $00ffc3fa
option_count           equ     $00ff6784
selected_option        equ     $00ffced4

navigate_record_selection_and_resume:
        movem.l (a7)+,d0
        move.l  d0,$38(a0)
        bsr.w   navigate_record_selection_and_resume-$37c8
        move.b  input_buttons.l,d0
        btst    #4,d0
        bne.b   navigate_record_selection_cancel
        btst    #6,d0
        bne.w   navigate_record_selection_accept
        move.b  input_directions.l,d0
        btst    #0,d0
        bne.w   .previous
        btst    #1,d0
        bne.w   .next
        rts
.previous:
        move.w  selected_option.l,d0
        subq.w  #1,d0
        bpl.b   .store_previous
        move.w  option_count.l,d0
        subq.w  #1,d0
.store_previous:
        move.w  d0,selected_option.l
        bsr.w   navigate_record_selection_and_resume+$2dc
        bra.w   navigate_record_selection_and_resume+$702
.next:
        move.w  selected_option.l,d0
        addq.w  #1,d0
        cmp.w   option_count.l,d0
        bcs.b   .store_next
        clr.w   d0
.store_next:
        move.w  d0,selected_option.l
        bsr.w   navigate_record_selection_and_resume+$2dc
        bra.w   navigate_record_selection_and_resume+$702
        ; Alternate entry +$78: publish the sentinel and resume.
navigate_record_selection_cancel:
        bsr.w   navigate_record_selection_and_resume+$6fa
        move.w  #$ffff,selected_option.l
        bra.b   navigate_record_selection_resume
        ; Alternate entry +$86: resume without changing the selection.
navigate_record_selection_accept:
        bsr.w   navigate_record_selection_and_resume+$70a
navigate_record_selection_resume:
        movea.l $38(a0),a2
        move.l  a2,$02(a0)
        jmp     (a2)

navigate_record_selection_and_resume_end:
        ifne    navigate_record_selection_cancel-navigate_record_selection_and_resume-$78
        fail    "cancel entry changed"
        endif
        ifne    navigate_record_selection_accept-navigate_record_selection_and_resume-$86
        fail    "accept entry changed"
        endif
        ifne    navigate_record_selection_and_resume_end-navigate_record_selection_and_resume-$94
        fail    "selection navigation size changed"
        endif
