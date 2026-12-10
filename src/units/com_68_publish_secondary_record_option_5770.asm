; Shadowrun Sega CD -- com 68 publish secondary record option 5770.
;
; COM_68.P [0x5770,0x5788), 24 bytes; mapped direct
; callers at +0x54AE. Matched record, option or scene data provides
; game-code provenance. Data bounds and runtime behavior remain unproven.

        org     $00ff5770

record_option_buffer          equ     $00ffcdea
published_option_value       equ     $00ffcff6

com_68_publish_secondary_record_option_5770:
        ; Publish the indexed record-option byte as a word.
        move.w  $40(a0),d0
        lea.l   record_option_buffer.l,a2
        clr.w   d1
        move.b  (a2,d0.w),d1
        move.w  d1,published_option_value.l
        rts

com_68_publish_secondary_record_option_5770_end:
        ifne    com_68_publish_secondary_record_option_5770_end-$00ff5788
        fail    "com_68_publish_secondary_record_option_5770 size changed"
        endif
