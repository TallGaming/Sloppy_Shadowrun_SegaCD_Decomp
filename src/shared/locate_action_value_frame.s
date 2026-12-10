; Locate an action-value display frame.
; COM_23.P [0x6B90,0x6BA2); 18 bytes in 8 game images.
; Scale D2 by $80 and add the result to display buffer $204400.
; Matched action-result display routines call this helper.

        org     $00ff6b90

display_buffer                 equ     $00204400

locate_action_value_frame:
        ; Calculate the action-value frame address.
        lsl.w     #$7,d2
        andi.l    #$ffff,d2
        lea.l     display_buffer.l,a1
        adda.l    d2,a1
        rts

locate_action_value_frame_end:
        ifne    locate_action_value_frame_end-locate_action_value_frame-$12
        fail    "locate_action_value_frame size changed"
        endif
