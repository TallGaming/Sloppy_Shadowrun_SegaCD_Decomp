; Draw one record-choice byte.
; COM_23.P [0x7AAC,0x7AE6); 58 bytes in 2 game images.
; Convert the input byte to a tile index using task word +$14, then
; write the two tile words through the existing VDP helper. The matched
; scaled record-choice display calls this routine.

        org     $00ff7aac

vdp_data_port                  equ     $00c00000
prepare_vdp_write              equ     $00ff0c68

draw_record_choice_byte:
        ; Calculate and draw the record-choice tiles.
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

draw_record_choice_byte_end:
        ifne    draw_record_choice_byte_end-draw_record_choice_byte-$3a
        fail    "draw_record_choice_byte size changed"
        endif
