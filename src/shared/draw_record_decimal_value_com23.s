; Draw a two-position record value for COM_23.
; COM_23.P [0x78B4,0x7910); 92 bytes in 2 game images.
; Divide the input word by ten to obtain quotient and remainder tile
; indices. Send the tile words through the existing VDP helper. Matched
; record-detail routines call this function. Input bounds are unproven.

        org     $00ff78b4

vdp_data_port                  equ     $00c00000
prepare_vdp_write              equ     $00ff0c68

draw_record_decimal_value_com23:
        ; Split the input into display indices.
        andi.l    #$ffff,d0
        divu.w    #$a,d0
        move.l    d0,d1
        swap      d1
        tst.w     d0
        bne.b     draw_record_decimal_value_com23_digits_ready
        move.w    #$a,d0
draw_record_decimal_value_com23_digits_ready:
        ; Draw the two display positions.
        lsl.w     #$2,d0
        lsl.w     #$2,d1
        ori.w     #$700,sr
        bsr.w     prepare_vdp_write
        move.w    (a3,d0.w),vdp_data_port.l
        move.w    (a3,d1.w),vdp_data_port.l
        andi.w    #$f8ff,sr
        addi.w    #$80,d5
        ori.w     #$700,sr
        bsr.w     prepare_vdp_write
        move.w    $2(a3,d0.w),vdp_data_port.l
        move.w    $2(a3,d1.w),vdp_data_port.l
        addi.w    #$80,d5
        andi.w    #$f8ff,sr
        rts

draw_record_decimal_value_com23_end:
        ifne    draw_record_decimal_value_com23_end-draw_record_decimal_value_com23-$5c
        fail    "draw_record_decimal_value_com23 size changed"
        endif
