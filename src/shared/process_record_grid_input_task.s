; Run the primary grid-input task and release the originating record.
; COM_10.P [0x98CA,0x9900); 54 bytes in 30 overlays.
; The separately matched grid-input body handles navigation and selection.

        org     $00ff98ca

step_grid_input                 equ $00ff9900
copy_record_view_descriptors    equ $00ff9bd2
send_display_command            equ $00ff2f94
end_record_task                 equ $00ff3ca8

process_record_grid_input_task:
        clr.b   $2d(a0)
; Alternate mapped entry skips the clear above.
process_record_grid_input_task_resume:
        move.w  #$ffff,$1e(a0)
        move.w  #$c0,$ffc90a.l
        bsr.w   step_grid_input
        movea.l $30(a0),a1
        clr.b   $2c(a1)
        tst.w   $21abe4.l
        bne.b   .copy_descriptors
        move.w  #$1c,d0
        bsr.w   send_display_command
.copy_descriptors:
        bsr.w   copy_record_view_descriptors
        bra.w   end_record_task
