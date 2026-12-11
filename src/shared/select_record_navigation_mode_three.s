; Pass mode three to the existing record-navigation continuation.
; The matched selection-navigation routine calls this entry.
; COM_10.P [0x7BAC,0x7BB4); 8 bytes in 29 verified copies.

        org     $00ff7bac

continue_navigation     equ     $00ff8f96

select_record_navigation_mode_three:
        move.b  #3,d0
        bra.w   continue_navigation

select_record_navigation_mode_three_end:
        ifne    select_record_navigation_mode_three_end-select_record_navigation_mode_three-$8
        fail    "select_record_navigation_mode_three size changed"
        endif
