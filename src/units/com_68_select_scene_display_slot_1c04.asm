; Shadowrun Sega CD -- com 68 select scene display slot 1c04.
;
; COM_68.P [0x1C04,0x1C1C), 24 bytes; mapped direct
; callers at +0x2D20, +0x2D30, +0x2D38. Matched record, option or scene data provides
; game-code provenance. Data bounds and runtime behavior remain unproven.

        org     $00ff1c04

scene_display_table_pointer   equ     $00ffce8e
copy_and_mark_display_slot    equ     $00ff36a6

com_68_select_scene_display_slot_1c04:
        ; Select scene display data and pass it to the existing slot helper.
        move.b  d0,d1
        lsr.w   #3,d0
        andi.l  #$1fff,d0
        movea.l scene_display_table_pointer.l,a2
        adda.l  d0,a2
        move.b  d1,d0
        bra.w   copy_and_mark_display_slot

com_68_select_scene_display_slot_1c04_end:
        ifne    com_68_select_scene_display_slot_1c04_end-$00ff1c1c
        fail    "com_68_select_scene_display_slot_1c04 size changed"
        endif
