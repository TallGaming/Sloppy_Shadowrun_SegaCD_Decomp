; Shadowrun Sega CD -- srun a publish group option value a716.
;
; SRUN_A.P [0xA716,0xA73E), 40 bytes; mapped direct
; callers at +0xA44A. Matched record, option or grid state supports
; game-code provenance. Data bounds and runtime behavior remain unproven.

        org     $00ffa716

record_option_buffer          equ     $00ffcdea
selected_group_index          equ     $00ffbfe6
selected_group_option         equ     $00ffbfe8
group_option_table            equ     $00ffbfec

srun_a_publish_group_option_value_a716:
        ; Publish the selected record option and update the group table.
        move.w  $40(a0),d0
        lea.l   record_option_buffer.l,a2
        clr.w   d1
        move.b  (a2,d0.w),d1
        move.w  d1,selected_group_option.l
        move.w  selected_group_index.l,d0
        lea.l   group_option_table.l,a2
        move.b  d1,(a2,d0.w)
        rts

srun_a_publish_group_option_value_a716_end:
        ifne    srun_a_publish_group_option_value_a716_end-$00ffa73e
        fail    "srun_a_publish_group_option_value_a716 size changed"
        endif
