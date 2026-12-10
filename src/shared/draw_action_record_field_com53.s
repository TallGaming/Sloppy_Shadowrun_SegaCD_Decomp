; Draw an action-record field for COM_53.
; COM_53.P [0x6EE4,0x6F28); 68 bytes in 3 game images.
; Use record byte +$3D to locate display data, then call the existing
; value and frame helpers. Matched action-result display routines call
; this function. Record and display bounds remain unproven.

        org     $00ff6ee4

display_state                  equ     $00ffc542
overlay_display_table          equ     $00ff8ca8
prepare_action_display_value   equ     $00ff7000
preserved_frame_transfer       equ     $00ff39ee

draw_action_record_field_com53:
        ; Locate the action-record display field.
        movem.l   a1,-(a7)
        clr.w     d0
        move.b    $3d(a1),d0
        move.w    d0,d2
        mulu.w    #$280,d0
        addi.l    #$20a400,d0
        movea.l   d0,a1
        ; Prepare the value and transfer the display.
        bsr.w     prepare_action_display_value
        lea.l     overlay_display_table.l,a2
        clr.w     d1
        move.b    (a2,d2.w),d1
        move.w    display_state.l,d3
        add.w     d1,d3
        add.w     d1,d3
        move.w    d3,display_state.l
        lsl.w     #$6,d1
        bsr.w     preserved_frame_transfer
        movem.l   (a7)+,a1
        rts

draw_action_record_field_com53_end:
        ifne    draw_action_record_field_com53_end-draw_action_record_field_com53-$44
        fail    "draw_action_record_field_com53 size changed"
        endif
