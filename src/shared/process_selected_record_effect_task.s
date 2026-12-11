; Run the selected-record value display and restore its input state.
; COM_10.P [0x8EDC,0x8F94); 184 bytes in 30 overlays.
; The registered task uses the selected record from $21ABD4. It runs the
; existing value and blink displays, waits for input, and clears the mode.
; The selected record fields and helper side effects remain unproved.

        org     $00ff8edc

selected_record                 equ $0021abd4
current_record                  equ $0021abde
selection_result                equ $00ffced4
input_hold                      equ $00ffc414
selected_record_id              equ $0021ad58
value_count                     equ $0021abf4
display_mode                    equ $0021ad52
button_edges                    equ $00ffc3f9
wait_task_tick                  equ $00ff3cea
end_record_task                 equ $00ff3ca8
prepare_selected_display        equ $00ff5bc8
prepare_selected_record         equ $00ff5bfe
update_record_display           equ $00ff5c5c
start_value_display             equ $00ff627a
start_record_blink              equ $00ff1472
send_display_command            equ $00ff2f94
reset_display_state             equ $00ff01c0

process_selected_record_effect_task:
        movea.l selected_record.l,a1
        cmpi.b  #$a,$79(a1)
        bcs.b   .start_display
        move.w  #1,selection_result.l
        clr.b   input_hold.l
        bra.w   end_record_task
.start_display:
        clr.w   selected_record_id.l
        move.b  $44(a1),$0021ad59.l
        move.w  #3,value_count.l
        move.w  #$c0,$ffc90a.l
        bsr.w   prepare_selected_display
        bsr.w   prepare_selected_record
        bsr.w   wait_task_tick
        movea.l selected_record.l,a1
        move.l  a1,current_record.l
        bsr.w   update_record_display
        bsr.w   wait_task_tick
        move.b  #1,display_mode.l
        bsr.w   start_value_display
.wait_value:
        bsr.w   wait_task_tick
        tst.b   $2c(a0)
        beq.b   .start_blink
        rts
.start_blink:
        bsr.w   wait_task_tick
        bsr.w   start_record_blink
.wait_button:
        bsr.w   wait_task_tick
        btst.b  #6,button_edges.l
        bne.b   .finish
        rts
.finish:
        clr.b   $2d(a0)
        bsr.w   wait_task_tick
        move.w  #$1c,d0
        bsr.w   send_display_command
        bsr.w   wait_task_tick
        clr.b   input_hold.l
        clr.b   display_mode.l
        jsr     reset_display_state.l
        bra.w   end_record_task
