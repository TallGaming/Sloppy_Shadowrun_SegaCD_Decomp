; Copy the byte at address zero only when the requested bit was already clear.
; COM_42.P +$2206

        org     $00ff2206

scene_bits              equ     $ffb26a
bit_result              equ     $ffb276

clear_scene_test_bit:
        move.w  scene_bits.l,d1
        bclr    d0,d1
        move.w  d1,scene_bits.l
        bne.b   .done
        move.b  $0.w,bit_result.l
.done:
        rts
