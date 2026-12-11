; Prepare the alternate battle-grid search for the selected record.
; BTL_11.D +$08B8, vector slot $14. Both called helpers remain separate.
; The caller supplies the record context; this entry increments the search
; parameter in D1 and sets the alternate-search flag before continuing.

        org     $002108b8

prepare_alternate_grid_search:
        bsr.w   $00210aa6
        addq.w  #1,d1
        move.w  #1,$00ffcfa6.l
        bsr.w   $002107ea
        rts

prepare_alternate_grid_search_end:
        ifne    prepare_alternate_grid_search_end-prepare_alternate_grid_search-$14
        fail    "alternate grid search size changed"
        endif
