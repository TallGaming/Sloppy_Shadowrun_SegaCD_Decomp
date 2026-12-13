; Restore the saved display slot and issue the scene refresh command.
; COM_68.P +$26C8. Opcode $42 uses the pointer at +$1726.

        org     $00ff26c8

script_cursor              equ     $00ffc40c
stop_fetch                 equ     $00ffc415
saved_slot                 equ     $00ffcfe0
saved_addresses            equ     $00ffcf76
load_slot                  equ     $00ff36a6
publish_command            equ     $00ff31e8

com_68_restore_script_display_slot_26c8:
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
