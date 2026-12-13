; Select the actor option summary or detail panel.
; Shadowrun actor records. Runtime bounds remain unproved.

        org     $00ff77de

option_mode         equ     $00ff67d6
saved_choice        equ     $00ffcfe4
option_pairs        equ     $0023e800
show_details        equ     $00ff787e

com_50_route_record_option_choice_77de:
        ; Mode zero uses the list index. Mode one shows the summary.
        cmpi.w  #0,option_mode.l
        beq.w   lookup_detail
        cmpi.w  #1,option_mode.l
        beq.b   lookup_summary
        move.w  saved_choice.l,d0
        bra.w   show_details

lookup_summary:
        andi.w  #$ff,d0
        lsl.w   #1,d0
        lea.l   option_pairs.l,a3
        move.b  (a3,d0.w),d0
        ; Continue into the separately matched summary routine.
        ds.b    96

lookup_detail:
        andi.w  #$ff,d0
        lsl.w   #1,d0
        lea.l   option_pairs.l,a3
        move.b  (a3,d0.w),d0
        ; Continue into show_details with the original slot number.
