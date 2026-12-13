; Read the selected scene offset and resume the script in Word RAM.
; COM_42.P +$22E2

        org     $00ff22e2

script_cursor           equ     $ffba0c
target_offset           equ     $ffc742

jump_to_scene_choice_offset:
        subq.l  #2,script_cursor.l
        move.w  target_offset.l,d0
        andi.l  #$ffff,d0
        addi.l  #$210000,d0
        move.l  d0,script_cursor.l
        rts
