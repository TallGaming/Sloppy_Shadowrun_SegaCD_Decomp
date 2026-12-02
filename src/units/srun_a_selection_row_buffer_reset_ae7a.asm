; SRUN_A.P [AE7A,AE92), 24 bytes.
; Reset the selection-row buffer at 237400 through 237CFF to 80008000.
; Exactly $240 (576) longwords are written; DBRA starts at $23F. RTS ends body.
; Caller ADDC initializes record destination 28 to 237840 before parsing
; local text controls. Maintained selection-row renderer 7CA4 consumes
; rows from 237400, linking this buffer to the game selection UI. This
; specific producer/consumer layout supports inferred game ownership;
; signature recurrence is within SRUN_A only. Generic transfer/render
; helpers remain preserved; supplier and runtime unknown.
        org $FFAE7A
srun_a_selection_row_buffer_reset_ae7a:
        lea       ($237400).l,a2
        move.w    #$23f,d4
        move.l    #$80008000,d0
.fill_rows:
        move.l    d0,(a2)+
        dbra      d4,.fill_rows
        rts       
        ifne *-$FFAE92
        fail "srun_a_selection_row_buffer_reset_ae7a end mismatch"
        endif
