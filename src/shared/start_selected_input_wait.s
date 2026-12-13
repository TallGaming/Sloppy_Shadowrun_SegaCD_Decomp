; Suspend script execution until the selected input task completes.
; COM_10.P +$1802

        org     $00ff1802

script_cursor           equ     $ffc40c
input_task              equ     $ff1820
register_task           equ     $ff3be8
script_wait             equ     $ffc414

start_selected_input_wait:
        lea     input_task.l,a1
        bsr.w   register_task
        bcc.w   .wait
        rts
.wait:
        move.w  d0,$2c(a1)
        move.w  #$ffff,script_wait.l
        rts
