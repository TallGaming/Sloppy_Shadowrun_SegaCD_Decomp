; Draw the target action field for COM_42.
; COM_42.P [0x717E,0x71AE); 48 bytes in 3 game images.
; Use target-record byte +$3D and the overlay table to prepare a
; display frame, then branch to the preserved frame-transfer helper.
; Matched action-display routines use the same target record. Bounds
; remain unproven.

        org     $00ff717e

target_record                  equ     $00ffc4c0
overlay_display_table          equ     $00ff8da0
preserved_frame_transfer       equ     $00ff39ee

draw_target_action_field_com42:
        ; Prepare the target-record action display.
        movea.l   target_record.l,a1
        clr.w     d1
        move.b    $3d(a1),d1
        move.w    #$5800,d0
        move.w    d1,d2
        mulu.w    #$280,d1
        addi.l    #$20a400,d1
        movea.l   d1,a1
        lea.l     overlay_display_table.l,a2
        clr.w     d1
        move.b    (a2,d2.w),d1
        lsl.w     #$6,d1
        bra.w     preserved_frame_transfer

draw_target_action_field_com42_end:
        ifne    draw_target_action_field_com42_end-draw_target_action_field_com42-$30
        fail    "draw_target_action_field_com42 size changed"
        endif
