; COM_23 and COM_24 dispatch state three through this tail.
; The caller at +$95CA awaits the initialized target record.
; BRA keeps the caller's return address on the stack.

        org     $00ff99cc

start_scene_target_record    equ     $00ff99f6

enter_scene_target_record:
        bra.w   start_scene_target_record
