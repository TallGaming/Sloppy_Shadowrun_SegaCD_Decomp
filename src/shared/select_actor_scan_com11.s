; Script command $67 selects the mode for the COM_11 actor scan.
; COM_11.P +$2AF2

        org     $00ff2af2

scan_actors             equ     $00ff8070

select_actor_scan_com11:
        move.b  d0,$ffcfc0.l
        bra.w   scan_actors
