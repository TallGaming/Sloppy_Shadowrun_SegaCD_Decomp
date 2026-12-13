; Load display slot three for the action record option task.
; Shadowrun script and record logic. Runtime bounds remain unverified.

        org     $00ff6d72

option_payload      equ     $00ff7ae6
copy_display_slot   equ     $00ff3bb0

load_action_display_slot_com23:
        ; The slot copy returns to the action record controller.
        lea.l   option_payload.l,a2
        move.b  #3,d0
        bra.w   copy_display_slot
