; SRUN_A.P +$B8EC | 1 mapped copy.
; The selection list and state checks pass an index in D0.
; Set the $22-byte record stride and the Word RAM destination.
; The existing copy routine reads twenty bytes starting at offset $12.

        org     $00ffb8ec

selection_data           equ     $0021ab00
record_source            equ     $0021ab82
copy_record_choice_data  equ     $00ffb96a

prepare_record_selection_data:
        move.w  #$22,d1
        movea.l record_source.l,a3
        lea.l   selection_data.l,a4
        bra.w   copy_record_choice_data
