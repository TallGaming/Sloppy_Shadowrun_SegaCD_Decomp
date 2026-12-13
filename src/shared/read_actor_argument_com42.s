; Return the cursor to the scene argument before processing its record.
; COM_42.P +$263C

        org     $00ff263c

script_cursor           equ     $ffba0c
process_record          equ     $ff4dca

read_actor_argument_com42:
        subq.l  #2,script_cursor.l
        bsr.w   process_record
        rts
