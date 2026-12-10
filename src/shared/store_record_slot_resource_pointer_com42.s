; Store a resource pointer for a selected record slot.
; Six overlays contain the identical [0x418E,0x41A8) body. A mapped
; resource-field path calls +0x4152, which calls this routine at +0x4156.
; The matched record-slot routine uses the same logic with a different table.
; Resource and table bounds remain unproven.

        org     $00ff418e

slot_resource_pointers         equ     $00ffc774

store_record_slot_resource_pointer_com42:
        ; Save the caller registers and index the pointer array.
        movem.l   d0/a3,-(a7)
        andi.w    #$3,d0
        lsl.w     #$2,d0
        lea.l     slot_resource_pointers.l,a3
        move.l    a2,(a3,d0.w)
        movem.l   (a7)+,d0/a3
        rts

store_record_slot_resource_pointer_com42_end:
        ifne    store_record_slot_resource_pointer_com42_end-store_record_slot_resource_pointer_com42-$1a
        fail    "store_record_slot_resource_pointer_com42 size changed"
        endif
