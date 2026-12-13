; Rewind the unused word and request the scene slot refresh.
; COM_23.P +$2BF8. Opcode $56 uses the pointer at +$19B0.

        org     $00ff2bf8

script_cursor              equ     $00ffb90c
stop_fetch                 equ     $00ffb915
queue_command              equ     $00ff36da

queue_script_slot_refresh_com23:
        subq.l    #$2,script_cursor.l
        move.b    #$ff,stop_fetch.l
        move.w    #$8400,d0
        bra.w     queue_command
