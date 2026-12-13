; Step through 34 page pairs and release the linked script record.
; Shadowrun script and record logic. Runtime bounds remain unverified.

        org     $00ffad44

yield_record        equ     $00ff3250
finish_record       equ     $00ff320e
transfer_frame      equ     $00ff3536
page_number         equ     $00ffc392
page_source         equ     $00ffc394
page_target         equ     $00ffc398
request_flags       equ     $00ffc353

srun_a_play_linked_page_sequence_ad44:
        ; The parent task at +$AD2A supplies the link at offset $30.
        move.w  #34,$26(a0)
        move.w  #1,$28(a0)
        bsr.w   yield_record
next_pair:
        move.w  $28(a0),page_number.l
        move.l  #$42000,page_source.l
        move.l  #$84400,page_target.l
        bset.b  #1,request_flags.l
        bsr.w   yield_record

        ; Present each half on a separate scheduler turn.
        lea.l   $00204400.l,a1
        move.w  #$2020,d0
        move.w  #$480,d1
        bsr.w   transfer_frame
        bsr.w   yield_record
        lea.l   $00204d00.l,a1
        move.w  #$2920,d0
        move.w  #$480,d1
        bsr.w   transfer_frame
        bsr.w   yield_record
        addq.w  #1,$28(a0)
        subq.w  #1,$26(a0)
        bne.b   next_pair
        movea.l $30(a0),a1
        clr.b   $2c(a1)
        bra.w   finish_record
