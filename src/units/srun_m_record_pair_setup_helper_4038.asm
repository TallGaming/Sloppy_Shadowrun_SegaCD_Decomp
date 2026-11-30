; Shadowrun Sega CD -- SRUN_M.PRG record-pair setup helper at +0x4038
;
; Canonical [0x4038,0x408E), runtime $00FF4038-$00FF408E. The matched
; table handler at +0x3EF6 passes its record in A0, calls this helper, then
; restores the caller's A0. This routine performs two lookups at the local
; record base +0x408E through preserved helper +0x5232. For each successful
; lookup it stores A0 at the result record's +$30, writes $0080/$0100 plus a
; byte $80 into offsets +$0A/+$08/+$06, and selects $0080 or $0140 for +$0E.
; Either failed lookup returns early; otherwise the second record is set up
; and the routine returns. The direct caller, shared local record and paired
; field writes establish an overlay-specific data path. Record and lookup
; semantics remain unnamed; helper body stays outside this source.
; Runtime behavior is unobserved.
;
; Exact bytes and the complete aligned instruction signature each occur once
; across the 46 hash-verified executable-bearing files.

        org     $00ff4038

record_result_base     equ     $00ff408e
record_lookup_helper   equ     $00ff5232

srun_m_record_pair_setup_helper_4038:
        lea.l   record_result_base.l,a1
        bsr.w   record_lookup_helper
        bcc.s   srun_m_record_pair_setup_helper_first_found
        rts

srun_m_record_pair_setup_helper_first_found:
        move.l  a0,$30(a1)
        move.w  #$0080,$0a(a1)
        move.w  #$0080,$0e(a1)
        move.w  #$0100,$08(a1)
        move.b  #$80,$06(a1)
        lea.l   record_result_base.l,a1
        bsr.w   record_lookup_helper
        bcc.s   srun_m_record_pair_setup_helper_second_found
        rts

srun_m_record_pair_setup_helper_second_found:
        move.l  a0,$30(a1)
        move.w  #$0080,$0a(a1)
        move.w  #$0140,$0e(a1)
        move.w  #$0100,$08(a1)
        move.b  #$80,$06(a1)
        rts

srun_m_record_pair_setup_helper_4038_end:
        ifne    srun_m_record_pair_setup_helper_4038_end-$00ff408e
        fail    "SRUN_M record-pair setup helper size/layout changed"
        endif
