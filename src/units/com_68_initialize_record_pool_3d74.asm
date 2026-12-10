; Shadowrun Sega CD -- COM_68.P Clear the record pool and four fixed resource-slot markers.
;
; Canonical [0x3D74,0x3DB2), 62 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x0106, +0x0178, +0x1D48, +0x233C, +0x236C, +0x2438, +0x2DFC enter this routine.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff3d74

resource_slot_table            equ     $0023e4f8
record_pool_mode               equ     $00ffc448
record_pool_state              equ     $00ffcff4
record_pool                    equ     $00ffd000

com_68_initialize_record_pool_3d74:
        ; Clear the record pool and four fixed resource-slot markers.
        move.w    #$3ff,d1
        cmpi.w    #$3,record_pool_mode.l
        bne.b     .prepare_pool
        move.w    #$1ff,d1
.prepare_pool:
        lea.l     record_pool.l,a0
        moveq     #$0,d0
.clear_pool:
        ; Clear the selected number of record-pool longwords.
        move.l    d0,(a0)+
        dbra      d1,.clear_pool
        lea.l     resource_slot_table.l,a2
        move.w    #$3,d0
.clear_resource_slot:
        ; Clear the marker word in each of four resource slots.
        clr.w     (a2)
        adda.l    #$82,a2
        dbra      d0,.clear_resource_slot
        clr.w     record_pool_state.l
        rts

com_68_initialize_record_pool_3d74_end:
        ifne    com_68_initialize_record_pool_3d74_end-$00ff3db2
        fail    "com_68_initialize_record_pool_3d74 size changed"
        endif
