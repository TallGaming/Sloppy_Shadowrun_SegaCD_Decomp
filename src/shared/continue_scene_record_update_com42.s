; Continue the scene-record update from three mapped branch entries. Clamp a
; record byte after subtraction, decrement the pending record count, or
; advance the scene counter before returning to the existing update flow.
;
; COM_42.P file+$4d5c; 54 code bytes.
; Mapped entries and internal branch targets have named labels.
; External helpers and data are not included in this source.

        org     $00ff4d5c

task_callback                  equ     $0002
saved_callback                 equ     $0038
motion_x                       equ     $0012
motion_y                       equ     $0016
task_motion_flag               equ     $002c
task_direction                 equ     $0030
existing_wait_for_timer_or_save_continuation_36ee equ     $00ff36ee
existing_helper_4ca8           equ     $00ff4ca8
existing_helper_4cce           equ     $00ff4cce


; Entry.
continue_scene_record_update_com42:
        movea.l   $ffc4b4.l,a1
        move.b    $78(a1),d0
        subi.b    #$a,d0
        bpl.b     continue_scene_record_update_com42_store_adjusted_value
        clr.b     d0

; Store adjusted value.
continue_scene_record_update_com42_store_adjusted_value:
        move.b    d0,$78(a1)
        bra.w     existing_helper_4cce

; Decrement record count.
continue_scene_record_update_com42_decrement_record_count:
        subq.b    #$1,$ffc4b2.l
        beq.w     continue_scene_record_update_com42_advance_scene_counter
        bra.w     existing_helper_4cce

; Advance scene counter.
continue_scene_record_update_com42_advance_scene_counter:
        addq.w    #$1,$ffc56c.l
        bsr.w     existing_wait_for_timer_or_save_continuation_36ee
        bra.w     existing_helper_4ca8
