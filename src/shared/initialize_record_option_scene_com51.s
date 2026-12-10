; Initialize the COM_51 record-option scene.
; COM_51.P [0x0122,0x01C0); 158 bytes in 2 game images.
; Initialize scene state and option-display values, call the existing
; overlay setup helpers, and clear the record-result work buffer. Matched
; record-option and result routines use the same state and buffer.
; Control falls through to the mapped overlay entry at +$01C0.

        org     $00ff0122

record_result_buffer           equ     $0021a800
overlay_option_table           equ     $00ffa4aa
overlay_state_bd08             equ     $00ffbd08
scene_flags                    equ     $00ffc352
scene_state_354                equ     $00ffc354
scene_state_356                equ     $00ffc356
scene_state_358                equ     $00ffc358
scene_state_3a2                equ     $00ffc3a2
scene_state_3ac                equ     $00ffc3ac
scene_state_422                equ     $00ffc422
scene_state_448                equ     $00ffc448
scene_state_44a                equ     $00ffc44a
option_display_base            equ     $00ffcd9c
first_option_display_code      equ     $00ffcda0
second_option_display_code     equ     $00ffcda4
third_option_display_code      equ     $00ffcda8
initialization_flag            equ     $00ffcffe
overlay_setup_step_one         equ     $00ff0224
overlay_setup_step_two         equ     $00ff2f7c
overlay_setup_step_three       equ     $00ff00de
overlay_setup_step_four        equ     $00ff157c
overlay_setup_step_five        equ     $00ff3b40

initialize_record_option_scene_com51:
        ; Initialize the record-option scene.
        move.l    #$4b800,scene_state_3a2.l
        move.w    #$1,initialization_flag.l
        move.w    overlay_state_bd08.l,d0
        lsl.w     #$1,d0
        lea.l     overlay_option_table.l,a1
        move.w    (a1,d0.w),scene_state_354.l
        move.w    #$0,scene_state_356.l
        move.l    #$90000,scene_state_358.l
        bset.b    #$0,scene_flags.l
        move.w    #$ffff,scene_state_422.l
        bsr.w     overlay_setup_step_one
        bsr.w     overlay_setup_step_two
        bsr.w     overlay_setup_step_three
        bsr.w     overlay_setup_step_four
        bsr.w     overlay_setup_step_five
        move.w    scene_state_448.l,scene_state_3ac.l
        move.w    #$c104,option_display_base.l
        move.w    #$e280,first_option_display_code.l
        move.w    #$c20c,second_option_display_code.l
        move.w    #$e4c0,third_option_display_code.l
        clr.w     scene_state_44a.l
        lea.l     record_result_buffer.l,a1
        move.w    #$2d9,d0
initialize_record_option_scene_com51_clear_result_buffer:
        ; Clear the record-result work buffer.
        clr.w     (a1)+
        dbra      d0,initialize_record_option_scene_com51_clear_result_buffer
        ; Continue at the mapped entry immediately after this span.

initialize_record_option_scene_com51_end:
        ifne    initialize_record_option_scene_com51_end-initialize_record_option_scene_com51-$9e
        fail    "initialize_record_option_scene_com51 size changed"
        endif
