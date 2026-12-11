; Pass mode two to the existing record-navigation continuation.
; The matched selection-navigation routine calls this entry.
; COM_10.P [0x7BBC,0x7BC4); 8 bytes in 29 verified copies.

        org     $00ff7bbc

continue_navigation     equ     $00ff8f96

select_record_navigation_mode_two:
        move.b  #2,d0
        bra.w   continue_navigation

select_record_navigation_mode_two_end:
        ifne    select_record_navigation_mode_two_end-select_record_navigation_mode_two-$8
        fail    "select_record_navigation_mode_two size changed"
        endif
