; Apply the same script cell offset to both battle grid buffers.
; COM_10.P +$2B86

        org     $00ff3288

grid_task               equ     $ff32f2
register_task           equ     $ff5232
grid_width              equ     $21aba2
first_grid              equ     $ffcfb0
second_grid             equ     $ffcfb4
script_wait             equ     $ffc414

srun_m_start_paired_grid_task_3288:
        lea     grid_task.l,a1
        bsr.w   register_task
        bcc.b   .read_cell
        rts
.read_cell:
        andi.l  #$ffff,d0
        addi.l  #$210000,d0
        movea.l d0,a2
        clr.w   d2
        clr.w   d3
        move.b  (a2)+,d2
        move.b  (a2)+,d3
        movea.l (a2),a2
        move.b  (a2)+,$27(a1)
        move.b  (a2)+,$29(a1)
        move.w  #$100,$22(a1)
        move.l  a2,$34(a1)

; Offset in bytes = twice the column plus twice the row times the width.
        lsl.w   #1,d3
        mulu.w  grid_width.l,d3
        lsl.w   #1,d2
        add.w   d3,d2
        andi.l  #$ffff,d2
        move.l  d2,d3
        add.l   first_grid.l,d2
        add.l   second_grid.l,d3
        move.l  d2,$3c(a1)
        move.l  d3,$12(a1)
        move.w  #$ffff,script_wait.l
        rts
