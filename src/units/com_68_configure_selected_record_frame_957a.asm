; Select one of two game record pointers, derive the display frame, update the
; current record fields, and retain the previous frame pointer in game state
; before invoking the existing record helper.
;
; COM_68.P file+$957a; 80 code bytes.
; Mapped callers, canonical copies and all control-flow targets were checked.
; External helper bodies and data are outside this source.

        org     $00ff957a

existing_helper_412e           equ     $00ff412e
existing_helper_416c           equ     $00ff416c


; Entry.
configure_selected_record_frame_com68:
        movea.l   $21abda.l,a1
        tst.b     $21ac17.l
        bne.b     configure_selected_record_frame_com68_derive_selected_frame
        movea.l   $21abde.l,a1

; Derive selected frame.
configure_selected_record_frame_com68_derive_selected_frame:
        bsr.w     existing_helper_416c
        lsr.w     #$1,d0
        move.b    d0,$43(a0)
        lsr.w     #$1,d0
        clr.w     d1
        move.b    $32(a0),d1
        mulu.w    d1,d0
        add.b     $33(a0),d0
        move.b    d0,$31(a0)
        move.b    d0,$9(a0)
        move.l    $34(a0),$21ac12.l
        move.l    #$ff95ca,$34(a0)
        move.w    #$100,$22(a0)
        bsr.w     existing_helper_412e
        rts
