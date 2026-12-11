; Pass the current choice status byte to the existing display helper.
; The matched choice-panel routine calls this entry.
; COM_10.P [0x7B30,0x7B3A); 10 bytes in 30 verified copies.

        org     $00ff7b30

record_choice_status    equ     $0021ab02
draw_choice_status      equ     $00ff71ec

draw_record_choice_status:
        move.b  record_choice_status.l,d0
        bra.w   draw_choice_status

draw_record_choice_status_end:
        ifne    draw_record_choice_status_end-draw_record_choice_status-$a
        fail    "draw_record_choice_status size changed"
        endif
