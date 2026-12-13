; Publish the choice argument and set the adjacent request word.
; COM_42.P +$22D2

        org     $00ff22d2

choice                  equ     $ffc740
request                 equ     $ffc73e

publish_scene_choice_com42:
        move.w  d0,choice.l
        move.w  #$ffff,request.l
        rts
