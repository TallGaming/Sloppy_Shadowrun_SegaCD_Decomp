; Shadowrun Sega CD -- srun a publish group identifier a6c8.
;
; SRUN_A.P [0xA6C8,0xA6E0), 24 bytes; mapped direct
; callers at +0xA3D8. Matched record, option or grid state supports
; game-code provenance. Data bounds and runtime behavior remain unproven.

        org     $00ffa6c8

record_option_buffer          equ     $00ffcde2
published_record_identifier   equ     $00ffbfe6

srun_a_publish_group_identifier_a6c8:
        ; Publish the indexed byte from the matched record-option list.
        move.w  $40(a0),d0
        lea.l   record_option_buffer.l,a2
        clr.w   d1
        move.b  (a2,d0.w),d1
        move.w  d1,published_record_identifier.l
        rts

srun_a_publish_group_identifier_a6c8_end:
        ifne    srun_a_publish_group_identifier_a6c8_end-$00ffa6e0
        fail    "srun_a_publish_group_identifier_a6c8 size changed"
        endif
