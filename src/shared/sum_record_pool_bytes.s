; Sum the record-pool bytes up to the terminator.
; COM_10.P [0x4E40,0x4E54); 20 bytes in 32 game images.
; The matched record-pool update calls this routine. Add each byte
; modulo 256 until the $FF terminator. The input bound is unproven.

        org     $00ff4e40

record_pool                    equ     $0021a800

sum_record_pool_bytes:
        ; Start at the record pool with a zero sum.
        lea.l     record_pool.l,a2
        clr.w     d0
sum_record_pool_bytes_next_byte:
        ; Accumulate one byte unless it is the terminator.
        cmpi.b    #$ff,(a2)
        beq.b     sum_record_pool_bytes_done
        add.b     (a2)+,d0
        bra.b     sum_record_pool_bytes_next_byte
sum_record_pool_bytes_done:
        rts

sum_record_pool_bytes_end:
        ifne    sum_record_pool_bytes_end-sum_record_pool_bytes-$14
        fail    "sum_record_pool_bytes size changed"
        endif
