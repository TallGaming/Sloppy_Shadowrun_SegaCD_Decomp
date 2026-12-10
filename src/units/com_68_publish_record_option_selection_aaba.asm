; Prepare the selected record work pointers, process record byte +$5B, copy
; the option value bytes into game state, and set the existing selection
; flags.
;
; COM_68.P file+$aaba; 52 code bytes.
; Mapped callers, canonical copies and all control-flow targets were checked.
; External helper bodies and data are outside this source.

        org     $00ffaaba

existing_helper_afa8           equ     $00ffafa8
existing_com_68_prepare_record_work_pointers_b032_b032 equ     $00ffb032


; Entry.
publish_record_option_selection_com68:
        bsr.w     existing_com_68_prepare_record_work_pointers_b032_b032
        clr.w     d0
        move.b    $5b(a1),d0
        bsr.w     existing_helper_afa8
        move.b    $21ab16.l,$21aaf9.l
        move.b    $21ab17.l,$21aafb.l
        move.w    #$4,$21aafc.l
        move.w    #$1,$ffce00.l
        rts
