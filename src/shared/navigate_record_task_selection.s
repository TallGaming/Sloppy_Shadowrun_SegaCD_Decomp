; Navigate a bounded task-record option list.
; COM_10.P [0x75C6,0x7642); 124 bytes in 31 overlays.
; Saves the BSR return PC in A0+$38. Button actions branch to the two
; mapped entries of the adjacent record-selection routine. A0+$2A holds
; the option count; helper effects and record bounds remain unproven.

        org     $00ff75c6

input_buttons          equ     $00ffc3f9
input_directions       equ     $00ffc3fa
selected_option        equ     $00ffced4

navigate_record_task_selection:
        movem.l (a7)+,d0
        move.l  d0,$38(a0)
        bsr.w   navigate_record_task_selection-$38dc
        btst    #6,input_buttons.l
        bne.w   navigate_record_task_selection-$8e
        btst    #4,input_buttons.l
        bne.w   navigate_record_task_selection-$9c
        btst    #0,input_directions.l
        bne.b   .previous
        btst    #1,input_directions.l
        bne.b   .next
        rts
.previous:
        bsr.w   navigate_record_task_selection+$8c
        move.w  selected_option.l,d0
        bne.b   .decrement
        move.w  $2a(a0),d0
.decrement:
        subq.w  #1,d0
        move.w  d0,selected_option.l
        bsr.w   navigate_record_task_selection+$7c
        bra.w   navigate_record_task_selection+$5ee
.next:
        bsr.w   navigate_record_task_selection+$8c
        move.w  selected_option.l,d0
        addq.w  #1,d0
        cmp.w   $2a(a0),d0
        bcs.b   .store_next
        clr.w   d0
.store_next:
        move.w  d0,selected_option.l
        bsr.w   navigate_record_task_selection+$7c
        bra.w   navigate_record_task_selection+$5ee

navigate_record_task_selection_end:
        ifne    navigate_record_task_selection_end-navigate_record_task_selection-$7c
        fail    "task selection navigation size changed"
        endif
