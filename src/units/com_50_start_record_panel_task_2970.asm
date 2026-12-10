; Start the COM_50.P panel record task when its state is clear.
; Pass the local descriptor to the existing helper. On carry clear,
; link the record, set its panel fields and mark the state active.
; The helper and descriptor remain outside this unit.

        org     $00ff2970

panel_record_state      equ     $00ffcff2
panel_record_data       equ     $00ffc90a
panel_record_descriptor equ     $00ff29a4
existing_record_setup   equ     $00ff3c38

com_50_start_record_panel_task_2970:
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

com_50_start_record_panel_task_2970_end:
        ifne    com_50_start_record_panel_task_2970_end-com_50_start_record_panel_task_2970-$34
        fail    "record panel task setup size changed"
        endif
