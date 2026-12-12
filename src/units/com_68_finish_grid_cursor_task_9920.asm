; COM_68.P +$9920 | 1 mapped copy.
; The second entry retains the input byte at +$2D.
; Process grid input before releasing the parent and copying the view.

        org     $00ff9920

grid_mode                equ     $0021abe4
queue_word               equ     $00ff31e8
finish_task              equ     $00ff3edc
grid_cursor_live_or_stream equ     $00ff9956
copy_view_descriptors    equ     $00ff9c0e
cursor_limit             equ     $00ffc90a

finish_grid_cursor_task:
        clr.b   $2d(a0)

update_grid:
        move.w  #$ffff,$1e(a0)
        move.w  #$c0,cursor_limit.l
        bsr.w   grid_cursor_live_or_stream
        movea.l $30(a0),a1
        clr.b   $2c(a1)
        tst.w   grid_mode.l
        bne.b   copy_view
        move.w  #$1c,d0
        bsr.w   queue_word

copy_view:
        bsr.w   copy_view_descriptors
        bra.w   finish_task
