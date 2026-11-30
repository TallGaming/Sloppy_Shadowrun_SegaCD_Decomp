; Shadowrun Sega CD -- SRUN_A.P indirect record setup
;
; Canonical [0x5DC6,0x5DF4), runtime $00FF5DC6-$00FF5DF4.
; Entry 4 of the 23-longword table at +0x4F82. The two consumers at
; +0x1F8C and +0x1F9A scale D0, load the indexed pointer and JMP (A2).
; The second consumer also fetches a longword script operand into D0.
;
; Pass the adjacent local record at +0x5DF4 to the preserved +0x314E
; helper. Carry set leaves the fields unchanged. Carry clear stores D0
; at +$3C, writes three word fields and sets the byte at $FFCEB0.
; Names describe observed accesses, without assigning unknown field roles.
; Explicit absolute-long and branch sizes retain the canonical encoding.

        org     $00ff5dc6

local_record            equ     $00ff5df4
record_helper           equ     $00ff314e
overlay_flag_ceb0       equ     $00ffceb0

srun_a_record_setup_5dc6:
        lea.l   local_record.l,a1
        bsr.w   record_helper
        bcc.b   .set_fields
        rts
.set_fields:
        move.l  d0,$003c(a1)
        move.w  #$003c,$0026(a1)
        move.w  #$0020,$002a(a1)
        move.w  #$0020,$0022(a1)
        move.b  #$ff,overlay_flag_ceb0.l
        rts

srun_a_record_setup_5dc6_end:
        ifne    srun_a_record_setup_5dc6_end-$00ff5df4
        fail    "SRUN_A record setup size/layout changed"
        endif
