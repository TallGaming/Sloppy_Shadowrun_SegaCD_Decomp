; Combine the indexed record byte and mode byte, with a minimum value of 2.
; Save the resulting word in the shared record-value accumulator.

        org     $00ffad22

current_record          equ $0021abda
record_value_index      equ $0021aae4
record_mode             equ $0021ab56
record_value_result     equ $0021abf0

compute_record_mode_minimum:
        movea.l current_record.l,a1
        move.w  record_value_index.l,d0
        addi.w  #$67,d0
        move.b  (a1,d0.w),d1
        lsr.b   #1,d1
        add.b   record_mode.l,d1
        andi.w  #$ff,d1
        cmpi.w  #2,d1
        bcc.b   compute_record_mode_minimum_store
        move.w  #2,d1

compute_record_mode_minimum_store:
        move.w  d1,record_value_result.l
        rts
