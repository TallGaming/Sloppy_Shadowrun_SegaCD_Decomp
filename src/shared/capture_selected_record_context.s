; Capture the selected record and dispatch its value context.
; COM_10.P [0x5784,0x57A4); 32 bytes in 31 overlays.
; Copy the selected-record pointer from $21ABD4 to $21ABDA and publish
; its first word masked to six bits at $21ABE2. Call the existing mode
; dispatcher at entry+$20. Helper effects and record bounds are unproven.

        org     $00ff5784

selected_record_pointer equ     $0021abd4
context_record_pointer  equ     $0021abda
selected_record_flags   equ     $0021abe2

capture_selected_record_context:
        movea.l selected_record_pointer.l,a1
        move.l  a1,context_record_pointer.l
        ; Preserve the explicit zero-displacement addressing mode.
        move.w  0(a1),d0
        andi.w  #$003f,d0
        move.w  d0,selected_record_flags.l
        bsr.w   capture_selected_record_context+$20
        rts

capture_selected_record_context_end:
        ifne    capture_selected_record_context_end-capture_selected_record_context-$20
        fail    "selected record context size changed"
        endif
