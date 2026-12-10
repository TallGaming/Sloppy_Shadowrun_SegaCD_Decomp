; Prepare a selected-record choice descriptor in six game overlays.
; Mapped caller +0x54BE follows the matched indexed action-field setup.
; Convert sixteen record-resource words, then register choice slot 3.
; Record and descriptor bounds and runtime behavior remain unproven.

        org     $00ff6262

record_resource_pointer       equ     $00ffc6cc
choice_descriptor_buffer      equ     $0023e800
register_choice_descriptor    equ     $00ff4152

prepare_record_choice_descriptor_com42_6262:
        ; Convert low bytes to the choice descriptor's $0E00 word format.
        movea.l record_resource_pointer.l,a2
        adda.l  #$40,a2
        lea.l   choice_descriptor_buffer.l,a3
        move.w  #$f,d1
.copy_word:
        move.w  (a2)+,d0
        andi.w  #$ff,d0
        ori.w   #$e00,d0
        move.w  d0,(a3)+
        dbra    d1,.copy_word
        ; Register the prepared descriptor; the helper remains separate.
        lea.l   choice_descriptor_buffer.l,a2
        move.b  #$3,d0
        bra.w   register_choice_descriptor

prepare_record_choice_descriptor_com42_6262_end:
        ifne    prepare_record_choice_descriptor_com42_6262_end-$00ff6296
        fail    "prepare_record_choice_descriptor_com42_6262 size changed"
        endif
