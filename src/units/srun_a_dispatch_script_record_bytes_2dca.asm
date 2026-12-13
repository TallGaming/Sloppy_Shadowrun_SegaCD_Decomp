; Return the argument word to the script and enter the record byte dispatcher.
; SRUN_A.P +$2DCA. Indexed pointer at +$1AC6.

        org     $00ff2dca

script_cursor              equ     $00ffc40c
stop_fetch                 equ     $00ffc415
dispatch_record_bytes      equ     $00ff0e3a

srun_a_dispatch_script_record_bytes_2dca:
        subq.l    #$2,script_cursor.l
        move.b    #$ff,stop_fetch.l
        bra.w     dispatch_record_bytes
