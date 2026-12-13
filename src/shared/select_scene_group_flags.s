; Select the scene record array and flag word used by the indexed field handler.
; COM_10.P +$1E60

        org     $00ff1e60

records                 equ     $ffbda6
flags                   equ     $ffbd76
field_handler           equ     $ff1e7a

select_scene_group_flags:
        lea     records.l,a1
        lea     flags.l,a2
        bra.b   field_handler
