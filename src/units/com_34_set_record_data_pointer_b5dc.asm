; Select a data pointer for a COM_34 game record.
; Clear the record's word at +$2A and copy its +$59 byte to +$2D.

        org     $00ffb5dc

record_data_table       equ $00ffce9e

com_34_set_record_data_pointer:
        lsl.w   #2,d0
        movea.l record_data_table.l,a2
        movea.l (a2,d0.w),a2
        move.l  a2,$1e(a0)
        clr.w   $2a(a0)
        move.b  $59(a0),$2d(a0)
        rts
