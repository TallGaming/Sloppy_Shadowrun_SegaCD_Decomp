; Double the selected-state count, after decrementing it when the IDs match.
; The zero-count path leaves the current D0 value unchanged.

        org     $00ffa722

selected_state_count    equ $0021abea
selected_state_id       equ $0021abe4
active_state_id         equ $0021ad4a

compute_selected_state_index:
        move.w  selected_state_count.l,d1
        beq.b   compute_selected_state_index_done
        move.w  selected_state_id.l,d0
        cmp.w   active_state_id.l,d0
        bne.b   compute_selected_state_index_shift
        subq.w  #1,d1

compute_selected_state_index_shift:
        lsl.w   #1,d1

compute_selected_state_index_done:
        rts
