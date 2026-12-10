; Start a record panel task if its state word is clear.
; COM_10.P [0x2970,0x29A4), 52 bytes in the selected overlays. This
; game-record setup matches the maintained COM_68 panel-task variant.
; The existing helper receives the local descriptor. On carry clear,
; link and initialize its record and mark the panel state active. The
; descriptor and helper remain separate; their effects are unproven.

        org     $00ff2970

panel_record_state      equ     $00ffcff2
panel_record_data       equ     $00ffc90a
panel_record_descriptor equ     $00ff29a4
existing_record_setup   equ     $00ff3be8

start_record_panel_task:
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

start_record_panel_task_end:
        ifne    start_record_panel_task_end-start_record_panel_task-$34
        fail    "record panel task setup size changed"
        endif
