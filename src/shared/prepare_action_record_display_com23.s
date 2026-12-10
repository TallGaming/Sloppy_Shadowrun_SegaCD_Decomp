; Prepare the action-record display for COM_23.
; COM_23.P [0x6916,0x6958); 66 bytes in 2 game images.
; The primary entry selects the target record and mode two. The internal
; entry accepts A1 and D0 from its caller. Both entries call the existing
; action display helpers. Record and display bounds remain unproven.

        org     $00ff6916

target_record                  equ     $00ffc3c0
action_result                  equ     $00ffc3d0
display_state_a                equ     $00ffc442
display_state_b                equ     $00ffc444
draw_action_record_field       equ     $00ff6a86
draw_action_result_from_table  equ     $00ff6aca
draw_action_decimal_result     equ     $00ff6b4e

prepare_action_record_display_com23:
        ; Select the target record and display mode.
        movea.l   target_record.l,a1
        move.w    #$2,d0
prepare_action_record_display_com23_display_entry:
        ; Internal entry: A1 and D0 are supplied by the caller.
        clr.w     display_state_a.l
        clr.w     display_state_b.l
        movem.l   d0,-(a7)
        bsr.w     draw_action_record_field
        movem.l   (a7)+,d0
        bsr.w     draw_action_result_from_table
        move.w    #$14,display_state_a.l
        move.w    #$4,d0
        bsr.w     draw_action_result_from_table
        move.w    action_result.l,d0
        bsr.w     draw_action_decimal_result
        rts

prepare_action_record_display_com23_end:
        ifne    prepare_action_record_display_com23_end-prepare_action_record_display_com23-$42
        fail    "prepare_action_record_display_com23 size changed"
        endif
