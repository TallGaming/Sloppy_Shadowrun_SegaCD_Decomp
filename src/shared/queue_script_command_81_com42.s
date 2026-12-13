; Append the low argument byte to the scene command prefix.
; COM_42.P +$1EBC. Opcode $15 uses the pointer at +$18D8.

        org     $00ff1ebc

queue_command              equ     $00ff3c7c

queue_script_command_81_com42:
        andi.w    #$ff,d0
        ori.w     #$8100,d0
        bra.w     queue_command
