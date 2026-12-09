; Select a record display value according to the current state.
; COM_10.P [0x946E,0x9488); 26 bytes in 31 overlays.
; A nonzero state byte at $21AB0F goes directly to the display helper.
; Otherwise, the byte at $21AB04 indexes the adjacent value table.
; The table and tail-called helper stay outside this source; table bounds
; and helper effects are not established.

        org     $00ff946e

display_state           equ     $0021ab0f
display_selection       equ     $0021ab04

select_record_display_by_state:
        move.b  display_state.l,d0
        bne.w   select_record_display_by_state-$4d8
        clr.w   d1
        move.b  display_selection.l,d1
        move.b  select_record_display_by_state_end(pc,d1.w),d0
        bra.w   select_record_display_by_state-$4d8

select_record_display_by_state_end:
        ifne    select_record_display_by_state_end-select_record_display_by_state-$1a
        fail    "record display state size changed"
        endif
