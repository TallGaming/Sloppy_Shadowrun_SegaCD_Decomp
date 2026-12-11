 ; Process a script-selected option panel in the COM overlays.
 ; COM_50.P [0x274A,0x2898); overlay-local helper addresses.
 ; The mapped stream initializer supplies the resource, geometry and
 ; selection pointer. COM_68 has a matched equivalent initializer.
 ; Resource, panel-transfer and input helpers remain separate.

        org     $00ff274a

request_flags           equ $00ffc352
request_destination     equ $00ffc358
resource_width          equ $00ffc35c
resource_height         equ $00ffc35e
resource_request        equ $00ffc360
input_busy              equ $00ffc3f8
input_active            equ $00ffc414
panel_records           equ $00ffcd92
selection_result        equ $00ffced4
resource_buffer         equ $00204400
wait_record_task        equ $00ff3d3a
transfer_panel          equ $00ff4020
publish_panel_mode      equ $00ff2f94
show_selection_marker   equ $00ff294c
process_panel_input     equ $00ff2898
finish_record_task      equ $00ff3cf8

com_50_process_stream_option_panel_274a:
        ; Request the panel resource and read its dimensions.
        move.w  $34(a0),resource_request.l
        move.l  #$84400,request_destination.l
        bset    #1,request_flags.l
        bsr.w   wait_record_task
        move.w  resource_width.l,$ffcd8e.l
        move.w  resource_height.l,$ffcd90.l
        move.w  $ffcd90.l,$42(a0)
        move.w  $e(a0),d0
        andi.w  #$fff,d0
        lsl.w   #5,d0
        move.w  $ffcd8e.l,d2
        move.w  $ffcd90.l,d1
        mulu.w  d2,d1
        lsl.w   #6,d1
        lea.l   resource_buffer.l,a1
        bsr.w   transfer_panel
        bsr.w   wait_record_task
        ; Publish the panel geometry and its display mode.
        move.w  $44(a0),d2
        lsl.w   #3,d2
        lea.l   panel_records.l,a1
        move.w  $ffcd8e.l,d0
        lsl.w   #1,d0
        move.b  d0,$4(a1,d2.w)
        move.w  $ffcd90.l,d5
        lsl.w   #1,d5
        move.b  d5,$5(a1,d2.w)
        move.w  $a(a0),$2(a1,d2.w)
        move.w  $e(a0),$6(a1,d2.w)
        move.w  #$8000,d0
        move.b  $45(a0),d0
        bsr.w   publish_panel_mode
        tst.w   $50(a0)
        beq.b   .wait_for_panel
        movea.l $52(a0),a1
        move.w  (a1),d0
        cmp.w   $42(a0),d0
        bcs.b   .save_selection
        clr.w   d0
.save_selection:
        move.w  d0,$40(a0)
        bsr.w   show_selection_marker
.wait_for_panel:
        bsr.w   wait_record_task
        tst.w   $50(a0)
        bne.b   .read_input
        clr.b   input_active.l
        bra.w   finish_record_task
.read_input:
        ; Wait for input and return the selected value or cancellation.
        bsr.w   wait_record_task
        tst.b   input_busy.l
        beq.b   .process_input
        rts
.process_input:
        bsr.w   wait_record_task
        bsr.w   process_panel_input
        tst.b   $2d(a0)
        bne.w   .cancel
        movea.l $52(a0),a1
        move.w  $40(a0),(a1)
        clr.w   selection_result.l
        move.w  #$8100,d0
        move.b  $45(a0),d0
        bsr.w   publish_panel_mode
        bsr.w   wait_record_task
        bsr.w   wait_record_task
        move.b  #$ff,$2c(a0)
        bsr.w   wait_record_task
        clr.b   input_active.l
        bra.w   finish_record_task
.cancel:
        move.w  #$ffff,selection_result.l
        move.w  #$8100,d0
        move.b  $45(a0),d0
        bsr.w   publish_panel_mode
        bsr.w   wait_record_task
        move.b  #$ff,$2c(a0)
        bsr.w   wait_record_task
        clr.b   input_active.l
        bra.w   finish_record_task
