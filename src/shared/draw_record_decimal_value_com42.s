; Draw a two-digit record value for the COM_42 family.
; COM_42.P [0x7CCA,0x7D26); 92 bytes in 6 game images.
; Divide the input word by ten to obtain the two display digits.
; Send the corresponding tile words through the existing VDP helper.
; Matched record-detail and status routines call this function.

        org     $00ff7cca

vdp_data_port                  equ     $00c00000
prepare_vdp_write              equ     $00ff0c4c

draw_record_decimal_value_com42:
        ; Split the input into decimal digit indices.
        andi.l    #$ffff,d0
        divu.w    #$a,d0
        move.l    d0,d1
        swap      d1
        tst.w     d0
        bne.b     draw_record_decimal_value_com42_digits_ready
        move.w    #$a,d0
draw_record_decimal_value_com42_digits_ready:
        ; Draw the digits through the existing VDP interface.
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

draw_record_decimal_value_com42_end:
        ifne    draw_record_decimal_value_com42_end-draw_record_decimal_value_com42-$5c
        fail    "draw_record_decimal_value_com42 size changed"
        endif
