; Shadowrun Sega CD -- COM_50.P selected-record action grid setup.
;
; Canonical [0x4C1A,0x4C32), 24 bytes. Mapped callers at
; +0x40E2, +0x5886 belong to the matched selected-record action path.
; Mask the game grid, call the preserved renderer, then queue its update.
; The renderer and queue helper remain outside this matched span.

        org     $00ff4c1a

mask_record_grid               equ     $00ff4c32
preserved_grid_renderer        equ     $00ffa7ce
queue_display_update           equ     $00ff2f94

com_50_prepare_record_action_grid_4c1a:
        ; Apply the two masks before the preserved renderer runs.
        move.w  #$ff00,d2
        move.w  #$3fff,d3
        bsr.w   mask_record_grid
        bsr.w   preserved_grid_renderer
        move.w  #$8b00,d0
        bra.w   queue_display_update

com_50_prepare_record_action_grid_4c1a_end:
        ifne    com_50_prepare_record_action_grid_4c1a_end-$00ff4c32
        fail    "com_50_prepare_record_action_grid_4c1a size changed"
        endif
