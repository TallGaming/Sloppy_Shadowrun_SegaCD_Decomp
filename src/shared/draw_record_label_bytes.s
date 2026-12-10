; Draw the bytes of a record label.
; COM_10.P [0x7B52,0x7B5E); 12 bytes in 33 game images.
; Read bytes through A3 and pass them to the existing label helper.
; D7 controls the DBRA loop. Matched record-label routines call here.
; Input bounds and helper effects remain unproven.

        org     $00ff7b52

draw_record_label_byte         equ     $00ff7b5e

draw_record_label_bytes:
        ; Draw the next label byte.
        move.b    (a3)+,d0
        bsr.w     draw_record_label_byte
        dbra      d7,draw_record_label_bytes
        rts

draw_record_label_bytes_end:
        ifne    draw_record_label_bytes_end-draw_record_label_bytes-$c
        fail    "draw_record_label_bytes size changed"
        endif
