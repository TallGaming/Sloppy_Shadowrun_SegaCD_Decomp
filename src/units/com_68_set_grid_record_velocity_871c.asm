; Shadowrun Sega CD -- COM_68.P Set a grid-record velocity from its direction and shared step magnitude.
;
; Canonical [0x871C,0x875A), 62 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x864A enter this routine.
; The matched grid initializer sets the step magnitude. Matched grid
; input routines use the same record direction and velocity fields.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff871c

grid_step_magnitude            equ     $00ffcff8

com_68_set_grid_record_velocity_871c:
        ; Set a grid-record velocity from its direction and shared step magnitude.
        movem.l   d0-d1,-(a7)
        move.l    grid_step_magnitude.l,d0
        clr.l     d1
        cmpi.b    #$0,$43(a0)
        beq.b     .store_velocity
        neg.l     d0
        cmpi.b    #$4,$43(a0)
        beq.b     .store_velocity
        clr.l     d0
        move.l    grid_step_magnitude.l,d1
        cmpi.b    #$2,$43(a0)
        beq.b     .store_velocity
        neg.l     d1
.store_velocity:
        ; Store the horizontal and vertical signed step values.
        move.l    d0,$12(a0)
        move.l    d1,$16(a0)
        movem.l   (a7)+,d0-d1
        rts

com_68_set_grid_record_velocity_871c_end:
        ifne    com_68_set_grid_record_velocity_871c_end-$00ff875a
        fail    "com_68_set_grid_record_velocity_871c size changed"
        endif
