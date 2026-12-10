; Shadowrun Sega CD -- srun a publish record option value 7c54.
;
; Reference SRUN_A.P [0x7C54,0x7C6C), 24 bytes in
; 1 game occurrence(s). Every occurrence has a mapped direct caller.
; Selected-record, action, option or grid state establishes game provenance.
; Referenced helpers and data remain separate. Bounds and runtime are unproven.

        org     $00ff7c54

record_option_buffer           equ     $00ffcdea
published_option_value         equ     $00ffcff4

srun_a_publish_record_option_value_7c54:
        ; Publish the indexed record-option byte as a word.
        move.w  $40(a0),d1
        lea.l   record_option_buffer.l,a1
        clr.w   d0
        move.b  (a1,d1.w),d0
        move.w  d0,published_option_value.l
        rts

srun_a_publish_record_option_value_7c54_end:
        ifne    srun_a_publish_record_option_value_7c54_end-$00ff7c6c
        fail    "srun_a_publish_record_option_value_7c54 size changed"
        endif
