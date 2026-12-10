; Draw one action-record byte for COM_42.
; COM_42.P [0x7EC2,0x7EFC); 58 bytes in 6 game images.
; Convert the input byte to a tile index using task word +$14, then
; write the two tile words through the existing VDP helper. The matched
; action-record table routine calls this helper.

        org     $00ff7ec2

vdp_data_port                  equ     $00c00000
prepare_vdp_write              equ     $00ff0c4c

draw_action_record_byte_com42:
        ; Calculate and draw the action-record tiles.
        andi.w    #$ff,d0
        lsl.w     #$1,d0
        add.w     $14(a0),d0
        ori.w     #$700,sr
        bsr.w     prepare_vdp_write
        move.w    d0,vdp_data_port.l
        andi.w    #$f8ff,sr
        addi.w    #$80,d5
        addq.w    #$1,d0
        ori.w     #$700,sr
        bsr.w     prepare_vdp_write
        move.w    d0,vdp_data_port.l
        andi.w    #$f8ff,sr
        subi.w    #$7e,d5
        rts

draw_action_record_byte_com42_end:
        ifne    draw_action_record_byte_com42_end-draw_action_record_byte_com42-$3a
        fail    "draw_action_record_byte_com42 size changed"
        endif
