; Compute the strip destination from a word column and a 128-byte row.
; COM_23.P +$41CC

        org     $00ff41cc

strip_destination          equ     $00ffc308

set_scene_strip_destination_com23:
        lsl.w     #$1,d0
        lsl.w     #$7,d1
        add.w     d1,d0
        addi.w    #$e000,d0
        move.w    d0,strip_destination.l
        rts
