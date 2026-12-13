; Advance the script display in 30-byte records until the marker byte.
; Shadowrun script and record logic. Runtime bounds remain unverified.

        org     $00ff8098

yield_record        equ     $00ff3250
set_timer           equ     $00ff3238
update_record       equ     $00ff326a
finish_record       equ     $00ff320e
transfer_frame      equ     $00ff3536
resource_target     equ     $00ffc388
request_flags       equ     $00ffc353
display_state       equ     $00ffc44e
record_column       equ     $00ffc934
record_row          equ     $00ffc936
script_pending      equ     $00ffc414

srun_a_step_script_display_8098:
        ; The table handler supplies A0 and the data and script cursors.
        bsr.w   yield_record
        move.l  #$a4000,resource_target.l
        bset.b  #3,request_flags.l
        move.w  #$10,d0
        bsr.w   set_timer
        bsr.w   yield_record
        move.w  #$ff40,display_state.l
        bsr.w   yield_record

next_record:
        ; Publish the current position. The separate helper transfers the frame.
        move.w  $20(a0),d0
        addi.w  #$e000,d0
        move.w  d0,record_row.l
        move.w  $1e(a0),record_column.l
        move.w  $20(a0),d0
        lsl.w   #5,d0
        move.w  #$380,d1
        movea.l $3c(a0),a1
        bsr.w   transfer_frame
        addi.l  #$700,$3c(a0)

        ; Reset the row after the initial run, then every eleven records.
        move.w  $1e(a0),d0
        addi.w  #$100,d0
        andi.w  #$effe,d0
        move.w  d0,$1e(a0)
        addi.w  #$38,$20(a0)
        subq.w  #1,$26(a0)
        bne.b   advance_script
        move.w  #$330,$20(a0)
        move.w  #11,$26(a0)
advance_script:
        addi.l  #$1e,$34(a0)
        move.w  $2a(a0),d0
        bsr.w   set_timer
        bsr.w   update_record
        move.w  $e(a0),display_state.l
        bsr.w   yield_record
        movea.l $34(a0),a1
        cmpi.b  #$23,(a1)
        bne.w   next_record
        clr.b   script_pending.l
        bra.w   finish_record
