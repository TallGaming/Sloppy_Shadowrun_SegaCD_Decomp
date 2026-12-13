; Load the record display payload into slot three.
; Shadowrun actor records. Runtime bounds remain unproved.

        org     $00ff6790

record_payload       equ     $00ff6a88
copy_display_slot    equ     $00ff36a6

com_68_load_record_display_slot_6790:
        ; The record display task selects this overlay's data for slot 3.
        lea.l   record_payload.l,a2
        move.b  #3,d0
        bra.w   copy_display_slot
