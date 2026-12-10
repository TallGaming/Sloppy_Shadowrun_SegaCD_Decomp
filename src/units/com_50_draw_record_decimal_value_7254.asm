; Shadowrun Sega CD -- COM_50.P draw a selected-record decimal value
;
; Canonical [0x7254,0x72B0), 92 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x719E, +0x71A8, +0x71B2, +0x71C2, +0x7246 enter this routine.
; The layout and game-record or grid data match the maintained draw_record_decimal_value_com23 path.
; The input mask retains the low byte before decimal conversion.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff7254

vdp_data_port                  equ     $00c00000
prepare_vdp_write              equ     $00ff0f36

com_50_draw_record_decimal_value_7254:
        ; Split the input into display indices.
        andi.l    #$ff,d0
        divu.w    #$a,d0
        move.l    d0,d1
        swap      d1
        tst.w     d0
        bne.b     com_50_draw_record_decimal_value_7254_digits_ready
        move.w    #$a,d0
com_50_draw_record_decimal_value_7254_digits_ready:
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

com_50_draw_record_decimal_value_7254_end:
        ifne    com_50_draw_record_decimal_value_7254_end-com_50_draw_record_decimal_value_7254-$5c
        fail    "com_50_draw_record_decimal_value_7254 size changed"
        endif
