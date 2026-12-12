; COM_10.P +$7BB4 | 31 mapped copies.
; The selection task calls this path for mode one.
; Keep the caller return address for the navigation continuation.

        org     $00ff7bb4

continue_navigation      equ     $00ff8f96

select_record_navigation_mode_one:
        move.b  #$1,d0
        bra.w   continue_navigation
