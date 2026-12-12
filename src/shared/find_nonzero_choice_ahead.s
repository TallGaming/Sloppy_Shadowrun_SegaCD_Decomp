; Check for a selectable entry at least four positions ahead of the cursor.
; COM_23.P +$732A, COM_24.P +$732A, COM_42.P +$7740, COM_43.P +$7740, COM_44.P +$7740, COM_53.P +$7740, COM_54.P +$7740, COM_74.P +$7740

        org     $00ff732a

; Return the first nonzero choice in D1.w and its index in D0.w.
; Set carry if the scan reaches the list length.
find_nonzero_choice_ahead:
        move.w  $1a(a0),d0
        addq.w  #4,d0
        movea.l $3c(a0),a1
.scan:
        cmp.w   $18(a0),d0
        bcc.b   .empty
        clr.w   d1
        move.b  (a1,d0.w),d1
        bne.b   .found
        addq.w  #1,d0
        bra.b   .scan
.found:
        andi.w  #$fffe,sr
        rts
.empty:
        ori.w   #1,sr
        rts
