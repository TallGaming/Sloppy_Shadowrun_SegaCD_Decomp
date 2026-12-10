; Shadowrun Sega CD -- com 68 prepare record action grid 4ede.
;
; COM_68.P [0x4EDE,0x4EF6), 24 bytes; mapped direct
; callers at +0x43CA, +0x5B3A. Matched record, option or grid state supports
; game-code provenance. Data bounds and runtime behavior remain unproven.

        org     $00ff4ede

mask_record_grid              equ     $00ff4ef6
preserved_grid_renderer       equ     $00ffa570
queue_display_update          equ     $00ff31e8

com_68_prepare_record_action_grid_4ede:
        ; Mask the game grid, then call the separate preserved renderer.
        move.w  #$ff00,d2
        move.w  #$3fff,d3
        bsr.w   mask_record_grid
        bsr.w   preserved_grid_renderer
        move.w  #$8b00,d0
        bra.w   queue_display_update

com_68_prepare_record_action_grid_4ede_end:
        ifne    com_68_prepare_record_action_grid_4ede_end-$00ff4ef6
        fail    "com_68_prepare_record_action_grid_4ede size changed"
        endif
