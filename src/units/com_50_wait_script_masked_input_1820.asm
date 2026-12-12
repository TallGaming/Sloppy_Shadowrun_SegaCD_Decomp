; COM_50.P +$1820 | 1 mapped registration(s).
; The script argument at +$2C supplies the mask in its low byte.
; Keep the task active until a selected button has a new input edge.

        org     $00ff1820

finish_task              equ     $00ff3cf8
input_edges              equ     $00ffc3f9
script_wait              equ     $00ffc414

wait_script_masked_input:
        move.b  input_edges.l,d0
        and.b   $2d(a0),d0
        bne.w   resume_script
        rts

resume_script:
        clr.b   script_wait.l
        bra.w   finish_task
