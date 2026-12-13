; Load the record display payload into slot three.
; Shadowrun actor records. Runtime bounds remain unproved.

        org     $00ff64ea

record_payload       equ     $00ff67b4
copy_display_slot    equ     $00ff3474

com_50_load_record_display_slot_64ea:
        ; The record display task selects this overlay's data for slot 3.
        lea.l   record_payload.l,a2
        move.b  #3,d0
        bra.w   copy_display_slot
