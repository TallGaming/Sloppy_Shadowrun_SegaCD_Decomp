; Register a display blink callback for the record in A0.
; COM_10.P [0x1472,0x14A4); 50 bytes in 30 overlays.
; The external helper receives the callback in A1. If carry is set, return.
; Otherwise link A0 to the new callback record, set A0+$2D to $FF, and
; initialize its display fields. Helper register effects are not established.

        org     $00ff1472

blink_callback          equ     $00ff14a4

start_record_display_blink:
        lea     blink_callback.l,a1
        bsr.w   start_record_display_blink+$2776
        bcc.b   .initialize
        rts
.initialize:
        move.l  a0,$30(a1)
        move.b  #$ff,$2d(a0)
        move.w  #$01a8,$0a(a1)
        move.w  #$0150,$0e(a1)
        move.w  #$000b,$08(a1)
        move.w  #$0100,$22(a1)
        rts

start_record_display_blink_end:
        ifne    start_record_display_blink_end-start_record_display_blink-$32
        fail    "record display blink setup size changed"
        endif
