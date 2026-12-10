; Shadowrun Sega CD -- COM_50.P prepare a game-record slot resource
;
; Canonical [0x32C6,0x3338), 114 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x804E enter this routine.
; The layout and game-record or grid data match the maintained srun_m_record_slot_resource_setup_5c1c path.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff32c6

adjacent_callback              equ     $00ff3338
register_record                equ     $00ff3c38
prepare_slot_value             equ     $00ff34b0
copy_record_data               equ     $00ff33d6
finish_record_setup            equ     $00ff33b2
resource_table                 equ     $0023e4f8
slot_buffer                    equ     $00ffc8b0

com_50_record_slot_resource_setup_32c6:
        ; Register the existing callback and return if allocation fails.
        lea.l     adjacent_callback.l,a1
        bsr.w     register_record
        bcc.w     com_50_record_slot_resource_setup_32c6_allocated
        rts
com_50_record_slot_resource_setup_32c6_allocated:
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

com_50_record_slot_resource_setup_32c6_end:
        ifne    com_50_record_slot_resource_setup_32c6_end-$00ff3338
        fail    "SRUN_M.PRG record-slot resource setup size changed"
        endif
