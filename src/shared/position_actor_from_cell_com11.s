; Convert the two actor cell bytes to world coordinates.
; COM_11.P [$4eac,$4ece)  |  34 bytes  |  entry evidence +$9880

        org      $00ff4eac


position_actor_from_cell_com11:
        ; Scale each coordinate by sixteen and add the common origin of $80.
        clr.w    d0
        move.b   $42(a0),d0
        lsl.w    #$4,d0
        addi.w   #$80,d0
        move.w   d0,$a(a0)
        clr.w    d0
        move.b   $43(a0),d0
        lsl.w    #$4,d0
        addi.w   #$80,d0
        move.w   d0,$e(a0)
        rts
