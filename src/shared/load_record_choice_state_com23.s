; Load the record-choice state for COM_23.
; COM_23.P [0x86A8,0x8700); 88 bytes in 2 game images.
; Use the overlay choice index to read table bytes and words into the
; record-choice state. Matched record-option display routines use the
; same fields. Table and index bounds remain unproven.

        org     $00ff86a8

choice_index                   equ     $00ffb232
choice_table_a                 equ     $00ffb264
choice_table_b                 equ     $00ffb274
choice_table_c                 equ     $00ffb284
choice_value_a                 equ     $00ffb294
choice_value_b                 equ     $00ffb296
choice_value_c                 equ     $00ffb298
choice_bits                    equ     $00ffc2c6
choice_state_a                 equ     $00ffc2c8
choice_state_b                 equ     $00ffc2ca
choice_state_c                 equ     $00ffc2cc
choice_state_d                 equ     $00ffc2ce
choice_state_e                 equ     $00ffc2d0

load_record_choice_state_com23:
        ; Load the selected record-choice state.
        move.w    choice_index.l,d0
        clr.w     d1
        lea.l     choice_table_a.l,a1
        move.b    (a1,d0.w),d1
        move.w    d1,choice_bits.l
        lea.l     choice_table_b.l,a1
        move.b    (a1,d0.w),d1
        move.w    d1,choice_state_a.l
        lea.l     choice_table_c.l,a1
        move.b    (a1,d0.w),d1
        move.w    d1,choice_state_b.l
        move.w    choice_value_a.l,choice_state_c.l
        move.w    choice_value_b.l,choice_state_d.l
        move.w    choice_value_c.l,choice_state_e.l
        rts

load_record_choice_state_com23_end:
        ifne    load_record_choice_state_com23_end-load_record_choice_state_com23-$58
        fail    "load_record_choice_state_com23 size changed"
        endif
