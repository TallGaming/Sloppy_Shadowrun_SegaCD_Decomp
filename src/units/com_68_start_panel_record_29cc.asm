; Start a COM_68 panel record if its state word is clear.
; COM_68.P [0x29CC,0x2A00), called from the matched panel initializer.
; The existing helper receives the local descriptor at +$2A00. On a
; carry-clear result, link the new record to A0, set its fields and mark
; $FFCFF4 active. The descriptor and helper remain separate.

        org     $00ff29cc

panel_record_state      equ     $00ffcff4
panel_record_data       equ     $00ffc90a
panel_record_descriptor equ     $00ff2a00
existing_record_setup   equ     $00ff3e1c

com_68_start_panel_record_29cc:
        tst.w   panel_record_state.l
        beq.b   .start
        rts

.start:
        lea.l   panel_record_descriptor.l,a1
        bsr.w   existing_record_setup
        bcc.b   .initialize
        rts

.initialize:
        move.l  a0,$30(a1)
        move.w  #$100,$22(a1)
        move.l  #panel_record_data,$34(a1)
        move.w  #$ffff,panel_record_state.l
        rts

com_68_start_panel_record_29cc_end:
        ifne    com_68_start_panel_record_29cc_end-com_68_start_panel_record_29cc-$34
        fail    "COM_68 panel record setup size changed"
        endif
