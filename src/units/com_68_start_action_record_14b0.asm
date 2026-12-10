; Start the COM_68 selected-record action task.
; COM_68.P [0x14B0,0x14E2), called by the matched action state routine.
; Pass the local descriptor to an existing helper. On carry clear, link
; its returned A1 record to A0 and set the original action fields. The
; descriptor, helper and record bounds remain outside this unit.

        org     $00ff14b0

action_record_descriptor equ    $00ff14e2
existing_record_setup    equ    $00ff3e1c

com_68_start_action_record_14b0:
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

com_68_start_action_record_14b0_end:
        ifne    com_68_start_action_record_14b0_end-com_68_start_action_record_14b0-$32
        fail    "COM_68 action record setup size changed"
        endif
