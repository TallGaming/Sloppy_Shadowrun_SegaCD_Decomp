; Draw an action result selected from a COM_23 display table.
; COM_23.P [0x6ACA,0x6B0E); 68 bytes in 2 game images.
; Use D0 to select an existing display descriptor, prepare its buffer,
; and call the preserved frame helper. Matched action-result displays
; call this routine. Descriptor and output bounds remain unproven.

        org     $00ff6aca

action_display_table           equ     $00ff6b0e
display_state                  equ     $00ffc442
prepare_action_display_value   equ     $00ff6ba2
preserved_frame_transfer       equ     $00ff344c

draw_action_result_from_table_com23:
        ; Resolve and draw the action display descriptor.
        movem.l   a1,-(a7)
        move.w    d0,d2
        lsl.w     #$2,d2
        lea.l     action_display_table.l,a2
        move.w    $2(a2,d2.w),d0
        andi.l    #$ffff,d0
        addi.l    #$204400,d0
        movea.l   d0,a1
        bsr.w     prepare_action_display_value
        move.w    (a2,d2.w),d1
        move.w    display_state.l,d3
        add.w     d1,d3
        add.w     d1,d3
        move.w    d3,display_state.l
        lsl.w     #$6,d1
        bsr.w     preserved_frame_transfer
        movem.l   (a7)+,a1
        rts

draw_action_result_from_table_com23_end:
        ifne    draw_action_result_from_table_com23_end-draw_action_result_from_table_com23-$44
        fail    "draw_action_result_from_table_com23 size changed"
        endif
