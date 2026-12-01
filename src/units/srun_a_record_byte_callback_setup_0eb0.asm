; Shadowrun Sega CD -- SRUN_A record-byte callback setup at +0x0EB0
;
; Canonical [0x0EB0,0x0EF4), runtime $00FF0EB0-$00FF0EF4. Matched caller
; +0x0E3A invokes this handler for each non-$FF byte in $FFCF9A, passing the
; byte in D0 and its slot index in D1. The routine registers callback entry
; +0x0EF4 through preserved allocator +0x314E. On the allocator's clear-
; carry path it writes record type $0400, stores the slot and byte at +$48
; and +$4A, then copies the selected two-word pair from local table +0x17DE
; into record fields +$0A/+$0E and +$1E/+$20. It calls matched transfer
; parameter setup +0x0E8C with the new record in A1. Record-field and table
; meanings remain unknown. The unique local caller/table path supports
; inferred game-specific ownership; runtime behavior is unobserved.
;
; Exact bytes and the complete aligned instruction signature each occur once
; across the 46 hash-verified executable-bearing files. The allocator at
; +0x314E remains preserved outside this source.

        org     $00ff0eb0

record_callback_entry   equ     $00ff0ef4
record_allocator        equ     $00ff314e
record_byte_table       equ     $00ff17de
record_transfer_setup   equ     $00ff0e8c

record_type_offset      equ     $0008
record_slot_byte_offset equ     $0009
record_table_a_offset   equ     $000a
record_table_b_offset   equ     $000e
record_transfer_slot    equ     $0048
record_transfer_byte    equ     $004a
record_table_c_offset   equ     $001e
record_table_d_offset   equ     $0020

srun_a_record_byte_callback_setup_0eb0:
        lea.l   record_callback_entry.l,a1
        bsr.w   record_allocator
        bcc.b   .record_ready
        rts
.record_ready:
        move.w  #$0400,record_type_offset(a1)
        move.b  d1,record_slot_byte_offset(a1)
        move.w  d1,record_transfer_slot(a1)
        move.w  d0,record_transfer_byte(a1)
        lsl.w   #$02,d1
        lea.l   record_byte_table.l,a4
        move.w  (a4,d1.w),record_table_a_offset(a1)
        move.w  $0002(a4,d1.w),record_table_b_offset(a1)
        move.w  (a4,d1.w),record_table_c_offset(a1)
        move.w  $0002(a4,d1.w),record_table_d_offset(a1)
        bsr.b   record_transfer_setup
        rts

srun_a_record_byte_callback_setup_0eb0_end:
        ifne    srun_a_record_byte_callback_setup_0eb0_end-$00ff0ef4
        fail    "SRUN_A record-byte callback setup size/layout changed"
        endif
