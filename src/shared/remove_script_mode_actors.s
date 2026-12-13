; Store the requested mode before the actor scan uses it to filter records.
; COM_10.P +$2B06

        org     $00ff2b06

requested_mode          equ     $ffcfc0
remove_actors           equ     $ff80fc

remove_script_mode_actors:
        move.b  d0,requested_mode.l
        bra.w   remove_actors
