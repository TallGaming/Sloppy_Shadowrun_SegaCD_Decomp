; Sum scene-record value bytes up to the terminator.
; COM_42.P [0x6344,0x6358); 20 bytes in 6 game images.
; Add bytes from the matched scene-value output buffer modulo 256
; until the $FF terminator. The input bound remains unproven.

        org     $00ff6344

scene_value_output             equ     $00ffc456

sum_scene_record_value_bytes:
        ; Start the scene-value sum.
        lea.l     scene_value_output.l,a2
        clr.w     d0
sum_scene_record_value_bytes_next_value:
        ; Accumulate the next value unless it is the terminator.
        cmpi.b    #$ff,(a2)
        beq.b     sum_scene_record_value_bytes_done
        add.b     (a2)+,d0
        bra.b     sum_scene_record_value_bytes_next_value
sum_scene_record_value_bytes_done:
        rts

sum_scene_record_value_bytes_end:
        ifne    sum_scene_record_value_bytes_end-sum_scene_record_value_bytes-$14
        fail    "sum_scene_record_value_bytes size changed"
        endif
