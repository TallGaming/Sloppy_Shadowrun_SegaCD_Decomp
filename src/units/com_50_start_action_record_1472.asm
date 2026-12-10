; Start the COM_50 selected-record action task.
; Pass its local descriptor to the existing setup helper. On carry
; clear, link the returned record and initialize its action fields.
; The helper and descriptor remain outside this unit.

        org     $00ff1472

action_record_descriptor equ    $00ff14a4
existing_record_setup    equ    $00ff3c38

com_50_start_action_record_1472:
        lea.l   action_record_descriptor.l,a1
        bsr.w   existing_record_setup
        bcc.b   .initialize
        rts

.initialize:
        move.l  a0,$30(a1)
        move.b  #$ff,$2d(a0)
        move.w  #$1a8,$0a(a1)
        move.w  #$150,$0e(a1)
        move.w  #$0b,$08(a1)
        move.w  #$100,$22(a1)
        rts

com_50_start_action_record_1472_end:
        ifne    com_50_start_action_record_1472_end-com_50_start_action_record_1472-$32
        fail    "COM_50 action record setup size changed"
        endif
