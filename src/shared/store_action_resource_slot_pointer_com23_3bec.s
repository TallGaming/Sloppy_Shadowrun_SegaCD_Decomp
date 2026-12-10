; Shadowrun Sega CD -- store action resource slot pointer com23 3bec.
;
; Reference COM_23.P [0x3BEC,0x3C06), 26 bytes
; in two game images. Both have mapped direct callers and a matched
; game-record caller or a mapped path from matched game-record code.
; Resource and record bounds and runtime behavior remain unproven.

        org     $00ff3bec

action_resource_slots          equ     $00ffc6da

store_action_resource_slot_pointer_com23_3bec:
        ; Store the supplied resource pointer in one of four action slots.
        movem.l d0/a3,-(a7)
        andi.w  #3,d0
        lsl.w   #2,d0
        lea.l   action_resource_slots.l,a3
        move.l  a2,(a3,d0.w)
        movem.l (a7)+,d0/a3
        rts

store_action_resource_slot_pointer_com23_3bec_end:
        ifne    store_action_resource_slot_pointer_com23_3bec_end-$00ff3c06
        fail    "store_action_resource_slot_pointer_com23_3bec size changed"
        endif
