; Shadowrun Sega CD -- SRUN_A.P record-slot resource setup at +0x460E
;
; Canonical [0x460E,0x4680), 114 bytes; main-CPU base $FF0000.
; Direct calls at +0x173A and +0x5F76 occur in matched record and
; script paths. The routine registers the adjacent callback, then uses a
; two-bit slot to select an $82-byte resource at $23E4F8. It stores the
; resource pointer and updated word in the new record, and calls existing
; copy helpers for the slot buffer at $FFC8B0 and the supplied A2 data.
; The resource, callbacks and helper bodies remain outside this unit.
; Record, slot and resource bounds and runtime behavior remain unproven.

        org     $00ff460e

adjacent_callback              equ     $00ff4680
register_record                equ     $00ff314e
prepare_slot_value             equ     $00ff47f8
copy_record_data               equ     $00ff471e
finish_record_setup            equ     $00ff46fa
resource_table                 equ     $0023e4f8
slot_buffer                    equ     $00ffc8b0

srun_a_record_slot_resource_setup_460e:
        ; Register the existing callback and return if allocation fails.
        lea.l     adjacent_callback.l,a1
        bsr.w     register_record
        bcc.w     srun_a_record_slot_resource_setup_460e_allocated
        rts
srun_a_record_slot_resource_setup_460e_allocated:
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

srun_a_record_slot_resource_setup_460e_end:
        ifne    srun_a_record_slot_resource_setup_460e_end-$00ff4680
        fail    "SRUN_A.P record-slot resource setup size changed"
        endif
