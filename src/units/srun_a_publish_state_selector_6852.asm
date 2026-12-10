; Shadowrun Sega CD -- srun a publish state selector 6852.
;
; SRUN_A.P [0x6852,0x686A), 24 bytes; mapped direct
; callers at +0x67F8. Matched record, option or grid state supports
; game-code provenance. Data bounds and runtime behavior remain unproven.

        org     $00ff6852

record_option_buffer          equ     $00ffcde2
published_record_identifier   equ     $00ffc038

srun_a_publish_state_selector_6852:
        ; Publish the indexed byte from the matched record-option list.
        move.w  $40(a0),d0
        lea.l   record_option_buffer.l,a2
        clr.w   d1
        move.b  (a2,d0.w),d1
        move.w  d1,published_record_identifier.l
        rts

srun_a_publish_state_selector_6852_end:
        ifne    srun_a_publish_state_selector_6852_end-$00ff686a
        fail    "srun_a_publish_state_selector_6852 size changed"
        endif
