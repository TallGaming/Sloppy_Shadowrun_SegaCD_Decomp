; Shadowrun Sega CD -- store a selected-record slot resource pointer.
;
; Reference COM_68.P [0x36E2,0x36FC), 26 bytes; 1 exact game occurrence(s).
; All occurrences have mapped direct callers. The maintained game-record
; layout and named data match the existing store_record_slot_resource_pointer path.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff36e2

slot_resource_pointers         equ     $00ffcf66

com_68_store_record_slot_resource_pointer_36e2:
        ; Save the caller registers and index the pointer array.
        movem.l   d0/a3,-(a7)
        andi.w    #$3,d0
        lsl.w     #$2,d0
        lea.l     slot_resource_pointers.l,a3
        move.l    a2,(a3,d0.w)
        movem.l   (a7)+,d0/a3
        rts

com_68_store_record_slot_resource_pointer_36e2_end:
        ifne    com_68_store_record_slot_resource_pointer_36e2_end-com_68_store_record_slot_resource_pointer_36e2-$1a
        fail    "com_68_store_record_slot_resource_pointer_36e2 size changed"
        endif
