 ; Advance a grid-backed record through its word data.
 ; COM_10.P [0x2BF0,0x2C3A); the same bytes occur in 30 overlays.
 ; The callback producer reads the script descriptor and computes the
 ; grid pointers, like the matched COM_68 grid-record initializer.
 ; Grid-writing and record-completion helpers remain separate.

        org     $00ff2bf0

apply_grid_words        equ $00ff2c3a
apply_grid_mask         equ $00ff2c82
record_active           equ $00ffc414
finish_record_task      equ $00ff3ca8

process_grid_record_update_com10:
        subq.b  #1,$22(a0)
        beq.b   .update
        rts
.update:
        ; Apply the next grid block and inspect its following word.
        movea.l $3c(a0),a2
        movea.l $34(a0),a1
        move.w  $26(a0),d4
        move.w  $28(a0),d5
        bsr.w   apply_grid_words
        move.w  (a1)+,d0
        bmi.b   .finish
        move.b  d0,$22(a0)
        move.l  a1,$34(a0)
        rts
.finish:
        cmpi.w  #$ffff,d0
        beq.b   .done
        movea.l $12(a0),a2
        move.w  $26(a0),d4
        move.w  $28(a0),d5
        bsr.w   apply_grid_mask
.done:
        clr.b   record_active.l
        bra.w   finish_record_task
