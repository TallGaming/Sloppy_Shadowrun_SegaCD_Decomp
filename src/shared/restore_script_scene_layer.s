; Stop on the argument and restore the saved layer selected by the scene.
; COM_10.P +$2662

        org     $00ff2662

script_cursor           equ     $ffc40c
stop_script             equ     $ffc415
layer_number            equ     $ffcfde
saved_layers            equ     $ffcf74
restore_layer           equ     $ff3474
queue_word              equ     $ff2f94

restore_script_scene_layer:
        subq.l  #2,script_cursor.l
        move.b  #$ff,stop_script.l
        move.w  layer_number.l,d0
        lsl.w   #2,d0
        lea     saved_layers.l,a3
        movea.l (a3,d0.w),a2
        move.w  layer_number.l,d0
        bsr.w   restore_layer
        move.w  #$8400,d0
        bra.w   queue_word
