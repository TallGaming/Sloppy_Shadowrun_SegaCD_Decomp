; Clear the result adjustment flag before the selected actor action.
; The dispatcher at +$4D92 uses slot one at +$4DA4.
; The record option publisher stores the zero-based choice plus one.
        org     $00ff4f4a

adjust_result_flag      equ     $00ffc53a
prepare_selected_record equ     $00ff4f5c

start_unadjusted_record_action:
        clr.w   adjust_result_flag.l
        bra.w   prepare_selected_record
