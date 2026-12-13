; The mapped branch at +$2AF8 follows the write of the requested actor mode. Scan all 32 records.
; COM_62.P +$8070, COM_63.P +$8070

        org     $00ff8070

requested_mode          equ     $00ffcfc0
actor_pool              equ     $00ffd000
actor_count             equ     $0021ac0e
initialize_actor        equ     $00ffb010

scan_actor_mode_com62:
        cmpi.b  #5,requested_mode.l
        bcs.b   .begin
        clr.w   actor_count.l
.begin:
        lea     actor_pool.l,a1
        move.b  requested_mode.l,d0
        move.w  #31,d6
.scan:
        tst.w   0(a1)
        beq.b   .next
        cmp.b   $47(a1),d0
        bne.b   .next
        bset    #6,7(a1)
        bclr    #5,7(a1)
        cmpi.b  #5,d0
        bcs.b   .next

; Only modes 5 and above rebuild the count and initialize each match.
        addq.w  #1,actor_count.l
        movem.l d0/d6/a0-a1,-(a7)
        movea.l a1,a0
        bsr.w   initialize_actor
        movem.l (a7)+,d0/d6/a0-a1
.next:
        adda.l  #$80,a1
        dbra    d6,.scan
        rts
