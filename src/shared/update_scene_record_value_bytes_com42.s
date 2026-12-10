; Update the scene-record value bytes.
; COM_42.P [0x6320,0x6344); 36 bytes in 6 game images.
; For the low five bits of D1, copy bytes from the source array to the
; destination array after adding one. Matched scene-record updates call
; this routine. Array bounds remain unproven.

        org     $00ff6320

scene_value_output             equ     $00ffc456
scene_value_input              equ     $00ffc7b6

update_scene_record_value_bytes_com42:
        ; Set up the source and destination arrays.
        lea.l     scene_value_output.l,a2
        lea.l     scene_value_input.l,a3
        andi.w    #$1f,d1
        beq.b     update_scene_record_value_bytes_com42_done
        subq.w    #$1,d1
update_scene_record_value_bytes_com42_next_value:
        ; Increment and copy one scene value.
        move.b    (a3)+,d0
        addq.b    #$1,d0
        move.b    d0,(a2)+
        dbra      d1,update_scene_record_value_bytes_com42_next_value
update_scene_record_value_bytes_com42_done:
        move.b    #$ff,(a2)
        rts

update_scene_record_value_bytes_com42_end:
        ifne    update_scene_record_value_bytes_com42_end-update_scene_record_value_bytes_com42-$24
        fail    "update_scene_record_value_bytes_com42 size changed"
        endif
