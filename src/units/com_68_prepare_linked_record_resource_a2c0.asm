; Shadowrun Sega CD -- com 68 prepare linked record resource a2c0.
;
; Reference COM_68.P [0xA2C0,0xA2EA), 42 bytes in
; 1 game occurrence(s). Every occurrence has a mapped direct caller.
; Selected-record, action, option or grid state establishes game provenance.
; Referenced helpers and data remain separate. Bounds and runtime are unproven.

        org     $00ffa2c0

linked_resource_table_pointer  equ     $00ffce92
preserved_frame_transfer       equ     $00ff41fa

com_68_prepare_linked_record_resource_a2c0:
        ; Select the linked-record resource and pass it to the preserved helper.
        clr.w   d0
        move.b  $8(a0),d0
        lsl.w   #2,d0
        movea.l linked_resource_table_pointer.l,a2
        movea.l (a2,d0.w),a2
        clr.l   d0
        move.b  $9(a0),d0
        subi.w  #$10,d0
        lsl.w   #3,d0
        adda.l  d0,a2
        movea.l (a2)+,a1
        move.w  (a2)+,d0
        move.w  (a2)+,d1
        bra.w   preserved_frame_transfer

com_68_prepare_linked_record_resource_a2c0_end:
        ifne    com_68_prepare_linked_record_resource_a2c0_end-$00ffa2ea
        fail    "com_68_prepare_linked_record_resource_a2c0 size changed"
        endif
