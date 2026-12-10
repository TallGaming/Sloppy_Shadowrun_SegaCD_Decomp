; Derive a selected-record display frame with the maintained helper, install
; its local frame pointer and size, and call the existing record update
; helper.
;
; COM_10.P file+$9548; 24 code bytes.
; Mapped callers, canonical copies and all control-flow targets were checked.
; External helper bodies and data are outside this source.

        org     $00ff9548

existing_helper_3efa           equ     $00ff3efa
existing_derive_selected_record_frame_9560 equ     $00ff9560


; Entry.
configure_selected_record_frame:
        bsr.w     existing_derive_selected_record_frame_9560
        move.l    #$ff959e,$34(a0)
        move.w    #$100,$22(a0)
        bsr.w     existing_helper_3efa
        rts
