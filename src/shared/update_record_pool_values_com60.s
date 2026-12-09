; Update action values for the active record pool.
; COM_60.P [0x43F4,0x4464); 112 bytes, also in COM_64.P.
; Scan 32 records at $FFD000 with an $80-byte stride. Eligible records
; receive the computed byte at +$7A and +$7B; $FFCE38 receives the
; maximum. The mapped scene-record path consumes these values. Record
; bounds and helper effects remain unproven.

        org     $00ff43f4

record_pool                    equ     $00ffd000
maximum_record_value           equ     $00ffce38
query_record_value_a           equ     $00ffa6d0
query_record_value_b           equ     $00ffa76c
prepare_record_value_a         equ     $00ff4e1c
prepare_record_value_b         equ     $00ff4e40

update_record_pool_values_com60:
        ; Clear the maximum and scan the record pool.
        movem.l   a0,-(a7)
        clr.b     maximum_record_value.l
        lea.l     record_pool.l,a1
        move.w    #$1f,d7
update_record_pool_values_com60_next_record:
        ; Skip records without bit 6 or with bit 5 set.
        btst.b    #$6,$7(a1)
        beq.b     update_record_pool_values_com60_advance_record
        btst.b    #$5,$7(a1)
        bne.b     update_record_pool_values_com60_advance_record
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
        bcc.b     update_record_pool_values_com60_store_value
        clr.b     d0
update_record_pool_values_com60_store_value:
        ; Store the value and keep the largest value seen.
        move.b    d0,$7a(a1)
        move.b    d0,$7b(a1)
        cmp.b     maximum_record_value.l,d0
        bcs.b     update_record_pool_values_com60_advance_record
        move.b    d0,maximum_record_value.l
update_record_pool_values_com60_advance_record:
        adda.l    #$80,a1
        dbra      d7,update_record_pool_values_com60_next_record
        movem.l   (a7)+,a0
        rts

update_record_pool_values_com60_end:
        ifne    update_record_pool_values_com60_end-update_record_pool_values_com60-$70
        fail    "update_record_pool_values_com60 size changed"
        endif
