; Read the selected scene offset and resume the script in Word RAM.
; COM_23.P +$24E4

        org     $00ff24e4

script_cursor           equ     $ffb90c
target_offset           equ     $ffc6a8

jump_to_scene_choice_offset_com23:
        subq.l  #2,script_cursor.l
        move.w  target_offset.l,d0
        andi.l  #$ffff,d0
        addi.l  #$210000,d0
        move.l  d0,script_cursor.l
        rts
