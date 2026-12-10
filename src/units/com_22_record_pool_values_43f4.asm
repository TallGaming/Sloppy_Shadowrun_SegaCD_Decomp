; Shadowrun Sega CD -- COM_22.P record-pool values at +0x43F4
;
; Canonical [0x43F4,0x4464), 112 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x4040 enter this routine. Its layout
; and record-pool state match the maintained COM_30 game-record path.
; It updates eligible record values through existing overlay helpers.
; Record and helper bounds and runtime behavior remain unproven.

        org     $00ff43f4

record_pool                    equ     $00ffd000
maximum_record_value           equ     $00ffce38
query_record_value_a           equ     $00ffa8da
query_record_value_b           equ     $00ffa976
prepare_record_value_a         equ     $00ff4e1c
prepare_record_value_b         equ     $00ff4e40

com_22_record_pool_values_43f4:
        ; Clear the maximum and scan the record pool.
        movem.l   a0,-(a7)
        clr.b     maximum_record_value.l
        lea.l     record_pool.l,a1
        move.w    #$1f,d7
com_22_record_pool_values_43f4_next_record:
        ; Skip records without bit 6 or with bit 5 set.
        btst.b    #$6,$7(a1)
        beq.b     com_22_record_pool_values_43f4_advance_record
        btst.b    #$5,$7(a1)
        bne.b     com_22_record_pool_values_43f4_advance_record
        ; Combine the record fields and helper results.
        bsr.w     query_record_value_a
        add.b     $51(a1),d1
        bsr.w     prepare_record_value_a
        bsr.w     prepare_record_value_b
        add.b     $50(a1),d0
        bsr.w     query_record_value_a
        lsl.w     #$1,d1
        add.b     d1,d0
        bsr.w     query_record_value_b
        sub.b     d1,d0
        bcc.b     com_22_record_pool_values_43f4_store_value
        clr.b     d0
com_22_record_pool_values_43f4_store_value:
        ; Store the value and keep the largest value seen.
        move.b    d0,$7a(a1)
        move.b    d0,$7b(a1)
        cmp.b     maximum_record_value.l,d0
        bcs.b     com_22_record_pool_values_43f4_advance_record
        move.b    d0,maximum_record_value.l
com_22_record_pool_values_43f4_advance_record:
        adda.l    #$80,a1
        dbra      d7,com_22_record_pool_values_43f4_next_record
        movem.l   (a7)+,a0
        rts

com_22_record_pool_values_43f4_end:
        ifne    com_22_record_pool_values_43f4_end-$00ff4464
        fail    "com_22_record_pool_values_43f4 size changed"
        endif
