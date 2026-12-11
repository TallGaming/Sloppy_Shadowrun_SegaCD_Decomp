 ; Publish a selected record-group state.
 ; SRUN_M.PRG [0x68D6,0x68F4). The matched group-input task
 ; supplies D1 as the index. The state table and service stay separate.

        org     $00ff68d6

first_group_state       equ $00ffcf50
record_group_table      equ $00ff68f4
publish_record_mode     equ $00ff58ea

srun_m_publish_record_group_state_68d6:
        move.w  d1,d2
        lsl.w   #1,d2
        lea.l   first_group_state.l,a2
        lea.l   record_group_table.l,a3
        move.w  (a2,d2.w),d3
        add.w   d1,d3
        move.w  d3,d0
        bsr.w   publish_record_mode
        rts
