; Yield until the descriptor task completes its eight-count delay.
; COM_42/43/44.P [$81c4,$81ca)  |  6 bytes  |  entry evidence +$8176

        org      $00ff81c4

yield_record                   equ     $00ff36ee

wait_scene_descriptor_delay_com42:
        ; The registering code initializes timer word $24 in the scene record.
        bsr.w    yield_record
        rts
