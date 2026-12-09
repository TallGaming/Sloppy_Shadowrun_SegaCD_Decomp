; Select a display slot from the current mode and dispatch it.
; COM_10.P [0xA048,0xA066); 30 bytes in 30 overlays.
; The mode word at $21AAE4 indexes the adjacent byte table. The byte
; selects a 32-byte descriptor at $FFCE8E; D0.B=3 selects the helper mode.
; The table and the tail-called helper remain outside this source.
; Table bounds and helper effects are not established.

        org     $00ffa048

selection_mode          equ     $0021aae4
display_descriptors     equ     $00ffce8e

select_mode_display_slot:
        move.w  selection_mode.l,d1
        clr.w   d0
        move.b  select_mode_display_slot_end(pc,d1.w),d0
        lsl.w   #5,d0
        movea.l display_descriptors.l,a2
        adda.w  d0,a2
        move.b  #3,d0
        bra.w   select_mode_display_slot-$6bd4

select_mode_display_slot_end:
        ifne    select_mode_display_slot_end-select_mode_display_slot-$1e
        fail    "mode display slot size changed"
        endif
