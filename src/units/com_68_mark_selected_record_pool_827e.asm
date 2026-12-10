; Mark active COM_68 records selected by the game record-group byte.
; Scan the 32 records at $FFD000 in $80-byte steps. For matching records,
; set bit 6 and clear bit 5 of byte +$07. When the selector is at least 5,
; count matching records and call the existing record helper for each one.
; The matched +$830A routine uses the same pool and +$47 selector. Record
; bounds and the external helper's effects are not established.

        org     $00ff827e

record_group_selector equ $00ffcfc2
record_pool           equ $00ffd000
selected_record_count equ $0021ac0e
existing_record_helper equ $00ffb068

mark_selected_record_pool_com68:
        cmpi.b  #5,record_group_selector.l
        bcs.b   mark_selected_record_pool_com68_prepare
        clr.w   selected_record_count.l

mark_selected_record_pool_com68_prepare:
        lea.l   record_pool.l,a1
        move.b  record_group_selector.l,d0
        move.w  #$001f,d6

mark_selected_record_pool_com68_scan:
        tst.w   $0(a1)
        beq.b   mark_selected_record_pool_com68_next
        cmp.b   $47(a1),d0
        bne.b   mark_selected_record_pool_com68_next
        bset    #6,$7(a1)
        bclr    #5,$7(a1)
        cmpi.b  #5,d0
        bcs.b   mark_selected_record_pool_com68_next
        addq.w  #1,selected_record_count.l
        movem.l d0/d6/a0-a1,-(a7)
        movea.l a1,a0
        bsr.w   existing_record_helper
        movem.l (a7)+,d0/d6/a0-a1

mark_selected_record_pool_com68_next:
        adda.l  #$80,a1
        dbra    d6,mark_selected_record_pool_com68_scan
        rts
