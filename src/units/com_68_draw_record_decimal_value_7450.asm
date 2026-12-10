; Shadowrun Sega CD -- COM_68.P draw a selected-record decimal value
;
; Canonical [0x7450,0x74AC), 92 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x739A, +0x73A4, +0x73AE, +0x73BE, +0x7442 enter this routine.
; The layout and game-record or grid data match the maintained draw_record_decimal_value_com23 path.
; The input mask retains the low byte before decimal conversion.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff7450

vdp_data_port                  equ     $00c00000
prepare_vdp_write              equ     $00ff0f14

com_68_draw_record_decimal_value_7450:
        ; Split the input into display indices.
        andi.l    #$ff,d0
        divu.w    #$a,d0
        move.l    d0,d1
        swap      d1
        tst.w     d0
        bne.b     com_68_draw_record_decimal_value_7450_digits_ready
        move.w    #$a,d0
com_68_draw_record_decimal_value_7450_digits_ready:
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

com_68_draw_record_decimal_value_7450_end:
        ifne    com_68_draw_record_decimal_value_7450_end-com_68_draw_record_decimal_value_7450-$5c
        fail    "com_68_draw_record_decimal_value_7450 size changed"
        endif
