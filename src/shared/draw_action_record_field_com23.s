; Draw an action-record field for COM_23.
; COM_23.P [0x6A86,0x6ACA); 68 bytes in 2 game images.
; Use record byte +$3D to locate display data, then call the existing
; value and preserved frame helpers. Matched action-result display
; routines call this function. Bounds remain unproven.

        org     $00ff6a86

display_state                  equ     $00ffc442
overlay_display_table          equ     $00ff8848
prepare_action_display_value   equ     $00ff6ba2
preserved_frame_transfer       equ     $00ff344c

draw_action_record_field_com23:
        ; Locate the action-record display field.
        movem.l   a1,-(a7)
        clr.w     d0
        move.b    $3d(a1),d0
        move.w    d0,d2
        mulu.w    #$280,d0
        addi.l    #$20a400,d0
        movea.l   d0,a1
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

draw_action_record_field_com23_end:
        ifne    draw_action_record_field_com23_end-draw_action_record_field_com23-$44
        fail    "draw_action_record_field_com23 size changed"
        endif
