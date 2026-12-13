; Rewind the argument and set the idle flag when the release task starts.
; COM_50.P +$189E. Opcode $70 uses the pointer at +$179E.

        org     $00ff189e

script_cursor              equ     $00ffc40c
wait_callback              equ     $00ff18c6
allocate_task              equ     $00ff3c38
pause_script               equ     $00ffc414
idle_wait                  equ     $00ffce74

com_50_start_idle_input_wait_189e:
        subq.l    #$2,script_cursor.l
        lea.l     wait_callback.l,a1
        bsr.w     allocate_task
        bcc.w     pause_for_release
        rts

pause_for_release:
        move.w    #$ffff,pause_script.l
        move.w    #$1,idle_wait.l
        rts
