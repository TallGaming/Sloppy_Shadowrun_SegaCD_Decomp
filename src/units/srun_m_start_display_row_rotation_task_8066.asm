; Shadowrun Sega CD -- start the display-row rotation task in SRUN_M.PRG
;
; Canonical [0x8066,0x8084), runtime $00FF8066-$00FF8084.
; The allocator receives the callback in A1 and returns the record in A1.
; Carry set means no record was allocated. On success, initialize that record
; while preserving the caller's A0. The branch target is part of this routine.

        org     $00ff8066

rotation_callback       equ     $00ff8084
allocate_task_record    equ     $00ff5232
init_rotation_record    equ     $00ff80be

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
        ifne    start_display_row_rotation_task_end-$00ff8084
        fail    "SRUN_M rotation task starter size changed"
        endif
