; Set up a record slot and its indexed game resource.
; COM_10.P [0x32C6,0x3338); 114 bytes in 30 overlays.
; This is the overlay variant of the matched SRUN_A record-slot setup.
; The resource, callback and helper bodies are separate. Bounds are unproven.

        org     $00ff32c6

adjacent_callback              equ     $00ff3338
register_record                equ     $00ff3be8
prepare_slot_value             equ     $00ff34b0
copy_record_data               equ     $00ff33d6
finish_record_setup            equ     $00ff33b2
resource_table                 equ     $0023e4f8
slot_buffer                    equ     $00ffc8b0

setup_record_slot_resource_com10:
        ; Register the existing callback and return if allocation fails.
        lea.l     adjacent_callback.l,a1
        bsr.w     register_record
        bcc.w     setup_record_slot_resource_com10_allocated
        rts
setup_record_slot_resource_com10_allocated:
        ; Store the slot, mode and selected resource pointer in the record.
        move.w    #$8,$2a(a1)
        bsr.w     prepare_slot_value
        andi.w    #$3,d0
        move.w    d0,$8(a1)
        move.b    d1,$29(a1)
        mulu.w    #$82,d0
        lea.l     resource_table.l,a3
        adda.l    d0,a3
        move.l    a3,$e(a1)
        addq.w    #$1,(a3)
        move.w    (a3),$12(a1)
        ; Copy to the indexed slot buffer and the caller-provided area.
        movem.l   a2,-(a7)
        clr.l     d0
        move.w    $8(a1),d0
        lsl.l     #$5,d0
        lea.l     slot_buffer.l,a2
        adda.l    d0,a2
        adda.l    #$2,a3
        bsr.w     copy_record_data
        movem.l   (a7)+,a2
        movea.l   $e(a1),a3
        adda.l    #$32,a3
        bsr.w     copy_record_data
        bsr.w     finish_record_setup
        rts

setup_record_slot_resource_com10_end:
        ifne    setup_record_slot_resource_com10_end-$00ff3338
        fail    "COM_10.P record-slot resource setup size changed"
        endif
