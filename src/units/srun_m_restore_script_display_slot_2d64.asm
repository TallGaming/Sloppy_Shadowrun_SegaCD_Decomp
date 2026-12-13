; Restore the saved display slot and issue the scene refresh command.
; SRUN_M.PRG +$2D64. Opcode $42 uses the pointer at +$1DE8.

        org     $00ff2d64

script_cursor              equ     $00ffc40c
stop_fetch                 equ     $00ffc415
saved_slot                 equ     $00ffcfde
saved_addresses            equ     $00ffcf74
load_slot                  equ     $00ff5dca
publish_command            equ     $00ff58ea

srun_m_restore_script_display_slot_2d64:
        subq.l    #$2,script_cursor.l
        move.b    #$ff,stop_fetch.l
        move.w    saved_slot.l,d0
        lsl.w     #$2,d0
        lea.l     saved_addresses.l,a3
        movea.l   (a3,d0.w),a2
        move.w    saved_slot.l,d0
        bsr.w     load_slot
        move.w    #$8400,d0
        bra.w     publish_command
