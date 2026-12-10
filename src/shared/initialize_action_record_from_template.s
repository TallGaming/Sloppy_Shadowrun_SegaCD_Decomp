; Initialize an action record from a byte stream and set its display state.
; COM_20.P [0x43AC,0x43F4), 72 bytes in 14 selected overlays.
; A0 is the record and A2 is the input stream. Copy one selector byte and
; 56 bytes to record fields. Select the word at +$06 using the record's
; +$47 byte and $FFCFC0, then set bytes +$78 and +$79 to ten. Three
; existing helpers finish the setup. The matched record-action tasks call
; this body. Input bounds and helper effects remain unproven.

        org     $00ff43ac

active_record_selector  equ     $00ffcfc0

initialize_action_record_from_template:
        move.b  (a2)+,$08(a0)
        movea.l a0,a3
        adda.l  #$40,a3
        move.w  #$37,d0

.copy_field:
        move.b  (a2)+,(a3)+
        dbra    d0,.copy_field
        move.w  #$a380,$06(a0)
        move.b  active_record_selector.l,d0
        cmp.b   $47(a0),d0
        bne.b   .set_record_fields
        move.w  #$a3c0,$06(a0)

.set_record_fields:
        move.b  #$0a,$78(a0)
        move.b  #$0a,$79(a0)
        bsr.w   initialize_action_record_from_template+$b00
        bsr.w   initialize_action_record_from_template+$c1e
        bsr.w   initialize_action_record_from_template+$c48
        rts

initialize_action_record_from_template_end:
        ifne    initialize_action_record_from_template_end-initialize_action_record_from_template-$48
        fail    "action record template initialization size changed"
        endif
