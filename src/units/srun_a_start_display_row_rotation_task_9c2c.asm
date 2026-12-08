; Shadowrun Sega CD -- start the display-row rotation task in SRUN_A.P
;
; Canonical [0x9C2C,0x9C4A), runtime $00FF9C2C-$00FF9C4A.
; The allocator receives the callback in A1 and returns the record in A1.
; Carry set means no record was allocated. On success, initialize that record
; while preserving the caller's A0. The branch target is part of this routine.

        org     $00ff9c2c

rotation_callback       equ     $00ff9c4a
allocate_task_record    equ     $00ff314e
init_rotation_record    equ     $00ff9c84

start_display_row_rotation_task:
        lea.l   rotation_callback.l,a1
        bsr.w   allocate_task_record
        bcc.b   .initialize
        rts

.initialize:
        movem.l a0,-(a7)
        movea.l a1,a0
        bsr.w   init_rotation_record
        movem.l (a7)+,a0
        rts

start_display_row_rotation_task_end:
        ifne    start_display_row_rotation_task_end-$00ff9c4a
        fail    "SRUN_A rotation task starter size changed"
        endif
