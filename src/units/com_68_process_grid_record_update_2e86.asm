 ; Advance a COM_68 grid-backed record through its word data.
 ; COM_68.P [0x2E86,0x2ED0). The matched grid initializer supplies
 ; the data and grid pointers. Grid helpers remain separate.

        org     $00ff2e86

apply_grid_words        equ $00ff2ed0
apply_grid_mask         equ $00ff2f18
record_active           equ $00ffceb0
finish_record_task      equ $00ff3edc

com_68_process_grid_record_update_2e86:
        subq.b  #1,$22(a0)
        beq.b   .update
        rts
.update:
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
