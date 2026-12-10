; Store a resource pointer for the selected record slot.
; COM_10.P [0x34B0,0x34CA); 26 bytes in 34 game images.
; The matched record-slot setup passes the resource in A2. Mask D0 to
; select one of four longword slots, and restore D0 and A3 on return.

        org     $00ff34b0

slot_resource_pointers         equ     $00ffcf64

store_record_slot_resource_pointer:
        ; Save the caller registers and index the pointer array.
        movem.l   d0/a3,-(a7)
        andi.w    #$3,d0
        lsl.w     #$2,d0
        lea.l     slot_resource_pointers.l,a3
        move.l    a2,(a3,d0.w)
        movem.l   (a7)+,d0/a3
        rts

store_record_slot_resource_pointer_end:
        ifne    store_record_slot_resource_pointer_end-store_record_slot_resource_pointer-$1a
        fail    "store_record_slot_resource_pointer size changed"
        endif
