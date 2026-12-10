; Shadowrun Sega CD -- COM_30.P selected-record action grid setup.
;
; Canonical [0x4BCA,0x4BE2), 24 bytes. Mapped callers at
; +0x4092, +0x5836 belong to the matched selected-record action path.
; All 2 exact occurrences have mapped callers and helper targets.
; Mask the game grid, call the preserved renderer, then queue its update.
; The renderer and queue helper remain outside this matched span.

        org     $00ff4bca

mask_record_grid               equ     $00ff4be2
preserved_grid_renderer        equ     $00ffa62c
queue_display_update           equ     $00ff2f94

prepare_record_action_grid_com_30_4bca:
        ; Apply the two masks before the preserved renderer runs.
        move.w  #$ff00,d2
        move.w  #$3fff,d3
        bsr.w   mask_record_grid
        bsr.w   preserved_grid_renderer
        move.w  #$8b00,d0
        bra.w   queue_display_update

prepare_record_action_grid_com_30_4bca_end:
        ifne    prepare_record_action_grid_com_30_4bca_end-$00ff4be2
        fail    "prepare_record_action_grid_com_30_4bca size changed"
        endif
