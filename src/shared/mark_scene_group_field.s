; Select the scene record array and flag word used by the indexed field handler.
; COM_10.P +$1DE0

        org     $00ff1de0

records                 equ     $ffbeb6
flags                   equ     $ffbd98
field_handler           equ     $ff1e28

mark_scene_group_field:
        lea     records.l,a1
        lea     flags.l,a2
        bra.b   field_handler
