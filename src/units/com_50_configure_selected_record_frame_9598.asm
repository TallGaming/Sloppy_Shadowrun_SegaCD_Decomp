; Derive a selected-record display frame with the maintained helper, install
; the COM_50 frame pointer and size, and call the existing record update
; helper.
;
; COM_50.P file+$9598; 24 code bytes.
; Mapped callers, canonical copies and all control-flow targets were checked.
; External helper bodies and data are outside this source.

        org     $00ff9598

existing_helper_3f4a           equ     $00ff3f4a
existing_derive_selected_record_frame_95b0 equ     $00ff95b0


; Entry.
configure_selected_record_frame_com50:
        bsr.w     existing_derive_selected_record_frame_95b0
        move.l    #$ff95ee,$34(a0)
        move.w    #$100,$22(a0)
        bsr.w     existing_helper_3f4a
        rts
