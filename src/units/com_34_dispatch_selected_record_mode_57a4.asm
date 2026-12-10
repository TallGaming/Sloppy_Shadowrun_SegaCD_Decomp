; Dispatch the selected-record context using its mode word.
; COM_34.P [0x57A4,0x57DC), reached from the matched context capture.
; Load A1 from $21ABDA. Modes one and two share a handler; modes three
; and four use separate handlers. Other values return. The existing
; tail targets and their effects are outside this unit.

        org     $00ff57a4

selected_record_context equ     $0021abda
selected_record_mode    equ     $0021abec
mode_one_two_handler    equ     $00ffa95a
mode_three_handler      equ     $00ffac24
mode_four_handler       equ     $00ffad78

com_34_dispatch_selected_record_mode_57a4:
        movea.l selected_record_context.l,a1
        cmpi.w  #1,selected_record_mode.l
        beq.w   mode_one_two_handler
        cmpi.w  #2,selected_record_mode.l
        beq.w   mode_one_two_handler
        cmpi.w  #3,selected_record_mode.l
        beq.w   mode_three_handler
        cmpi.w  #4,selected_record_mode.l
        beq.w   mode_four_handler
        rts

com_34_dispatch_selected_record_mode_57a4_end:
        ifne    com_34_dispatch_selected_record_mode_57a4_end-com_34_dispatch_selected_record_mode_57a4-$38
        fail    "selected record mode dispatch size changed"
        endif
