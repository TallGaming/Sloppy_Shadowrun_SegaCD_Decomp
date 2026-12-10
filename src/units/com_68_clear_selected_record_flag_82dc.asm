; Clear bit 6 in active COM_68 records selected by the game group byte.
; Scan the 32 records at $FFD000 in $80-byte steps. Only records whose
; byte +$47 matches the selector are changed. The matched +$830A routine
; uses the same pool and selection rule. Record bounds remain unproven.

        org     $00ff82dc

record_group_selector equ $00ffcfc2
record_pool           equ $00ffd000

clear_selected_record_flag_com68:
        lea.l   record_pool.l,a1
        move.b  record_group_selector.l,d0
        move.w  #$001f,d6

clear_selected_record_flag_com68_scan:
        tst.w   $0(a1)
        beq.b   clear_selected_record_flag_com68_next
        cmp.b   $47(a1),d0
        bne.b   clear_selected_record_flag_com68_next
        bclr    #6,$7(a1)

clear_selected_record_flag_com68_next:
        adda.l  #$80,a1
        dbra    d6,clear_selected_record_flag_com68_scan
        rts
