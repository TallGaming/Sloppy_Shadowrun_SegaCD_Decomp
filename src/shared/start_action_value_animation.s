; Start an action-value task and initialize its record list.
; COM_42.P [0x6986,0x69E2); 92 bytes in 6 overlays.
; The matched action result path consumes the $FFC7B6 list and its
; count at $FFC4DA. This routine starts callback +$69EC, copies each
; value shifted left two bits with a helper-derived companion byte, and
; clears the $FFC456 result buffer. Callback and helpers remain separate.
; List bounds and helper effects are not established.

        org     $00ff6986

action_value_callback          equ     $00ff69ec
action_values                  equ     $00ffc7b6
action_value_count             equ     $00ffc4da
result_values                  equ     $00ffc456
start_task                     equ     $00ff3608
value_helper                   equ     $00ff3f22

start_action_value_animation:
        ; Start the existing callback and return on failure.
        lea.l     action_value_callback.l,a1
        bsr.w     start_task
        bcc.b     start_action_value_animation_task_started
        rts
start_action_value_animation_task_started:
        ; Shift each input left two bits and add a helper-derived companion.
        move.b    #$ff,$2c(a0)
        move.l    a0,$30(a1)
        movea.l   a1,a2
        adda.l    #$40,a2
        lea.l     action_values.l,a3
        move.w    action_value_count.l,d4
        subq.w    #$1,d4
start_action_value_animation_copy_action_value:
        move.b    (a3)+,d0
        lsl.b     #$2,d0
        move.b    d0,(a2)+
        bsr.w     value_helper
        andi.b    #$7,d0
        addq.w    #$1,d0
        move.b    d0,(a2)+
        dbra      d4,start_action_value_animation_copy_action_value
        ; Set the task state and clear the result words.
        move.w    #$201,$22(a1)
        lea.l     result_values.l,a2
        move.w    #$f,d0
start_action_value_animation_clear_result_word:
        clr.w     (a2)+
        dbra      d0,start_action_value_animation_clear_result_word
        rts

start_action_value_animation_end:
        ifne    start_action_value_animation_end-start_action_value_animation-$5c
        fail    "start_action_value_animation size changed"
        endif
