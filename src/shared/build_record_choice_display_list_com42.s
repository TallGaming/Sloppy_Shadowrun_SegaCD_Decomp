; Build the record-choice display list for COM_42.
; COM_42.P [0x7768,0x77B2); 74 bytes in 6 game images.
; Read the choice data referenced by the task record and write the
; matched record bit-option buffer. Existing helpers draw the selected
; values. Record and output bounds remain unproven.

        org     $00ff7768

record_option_buffer           equ     $00ffc426
draw_record_choice_value       equ     $00ff77b2

build_record_choice_display_list_com42:
        ; Prepare the record-choice display and output buffer.
        lea.l     record_option_buffer.l,a2
        movea.l   $3c(a0),a1
        move.w    #$c588,d5
        move.w    $1a(a0),d0
        move.w    #$3,d4
        clr.w     d6
build_record_choice_display_list_com42_next_choice:
        ; Process the next choice.
        clr.w     d1
        move.b    (a1,d0.w),d1
        beq.b     build_record_choice_display_list_com42_test_choice_end
        move.b    d0,(a2)+
        bsr.w     draw_record_choice_value
        addi.w    #$100,d5
        addq.w    #$1,d6
        bra.b     build_record_choice_display_list_com42_advance_choice
build_record_choice_display_list_com42_test_choice_end:
        addq.w    #$1,d0
        cmp.w     $18(a0),d0
        bcc.b     build_record_choice_display_list_com42_finish_choices
        bra.b     build_record_choice_display_list_com42_next_choice
build_record_choice_display_list_com42_advance_choice:
        addq.w    #$1,d0
        cmp.w     $18(a0),d0
        bcc.b     build_record_choice_display_list_com42_finish_choices
        dbra      d4,build_record_choice_display_list_com42_next_choice
build_record_choice_display_list_com42_finish_choices:
        move.b    d6,$2d(a0)
        rts

build_record_choice_display_list_com42_end:
        ifne    build_record_choice_display_list_com42_end-build_record_choice_display_list_com42-$4a
        fail    "build_record_choice_display_list_com42 size changed"
        endif
