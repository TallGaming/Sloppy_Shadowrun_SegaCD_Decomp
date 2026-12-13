; Store the requested mode before the actor scan uses it to filter records.
; COM_10.P +$2AFC

        org     $00ff2afc

requested_mode          equ     $ffcfc0
clear_flags             equ     $ff80ce

clear_script_actor_flag:
        move.b  d0,requested_mode.l
        bra.w   clear_flags
