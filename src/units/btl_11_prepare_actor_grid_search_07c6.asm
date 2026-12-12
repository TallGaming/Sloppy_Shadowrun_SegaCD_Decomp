; BTL_11.D +$07C6, vector slot $08. Set up the actor's grid search.
; Use the record byte at +$7F to select the pointer for A4. Unlike the
; alternate entry at +$08B8, this path clears the search mode word.

        org     $002107c6

prepare_grid_context    equ $00210aa6
lookup_actor_pointer    equ $00211062
search_grid             equ $002107ea
search_mode             equ $00ffcfa6

prepare_actor_grid_search:
        bsr.w   prepare_grid_context
        clr.w   d0
        move.b  $7f(a1),d0
        bsr.w   lookup_actor_pointer
        movea.l d0,a4
        move.w  #$ffff,d6
        addq.w  #1,d1
        move.w  #0,search_mode.l
        bsr.w   search_grid
        rts
