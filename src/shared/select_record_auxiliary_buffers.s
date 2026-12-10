; Select two auxiliary buffers from byte +$44 of the current game record.
; The respective buffer strides are $50 and 8 bytes.

        org     $00ffafaa

current_record          equ $0021abd4
record_buffer_a         equ $00ffcfea
record_buffer_b         equ $00ffcfee
buffer_a_base           equ $00ffc090
buffer_b_base           equ $00ffc1d0

select_record_auxiliary_buffers:
        movea.l current_record.l,a2
        clr.w   d0
        move.b  $44(a2),d0
        mulu.w  #$50,d0
        addi.l  #buffer_a_base,d0
        move.l  d0,record_buffer_a.l
        clr.w   d0
        move.b  $44(a2),d0
        mulu.w  #8,d0
        addi.l  #buffer_b_base,d0
        move.l  d0,record_buffer_b.l
        rts
