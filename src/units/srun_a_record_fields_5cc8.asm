; Shadowrun Sega CD -- SRUN_A.P table-selected record fields
;
; Canonical [0x5CC8,0x5CFA), runtime $00FF5CC8-$00FF5CFA.
; Entry 3 in the 23-pointer table at +0x4F82, selected by the indexed
; MOVEA/JMP consumers at +0x1F8C and +0x1F9A. The latter consumer also
; obtains a longword script operand before entering the selected handler.
;
; The preserved +0x314E helper receives A1 pointing at the adjacent
; local data block. Carry set returns without changing fields. Carry clear
; writes two words and a byte relative to A1 as left by the helper, then
; sets two overlay bytes; the helper's effect on A1 is not assumed here.
; The constants and address-based names avoid guessing gameplay meanings.
; Explicit absolute-long addressing and branch sizes preserve the encoding.

        org     $00ff5cc8

local_record            equ     $00ff5cfa
record_helper           equ     $00ff314e
overlay_flag_c415       equ     $00ffc415
overlay_flag_ceb0       equ     $00ffceb0

srun_a_record_fields_5cc8:
        lea.l   local_record.l,a1
        bsr.w   record_helper
        bcc.b   .set_fields
        rts
.set_fields:
        move.w  #$ffff,$0012(a1)
        move.w  #$00c0,$0026(a1)
        move.b  #2,$0006(a1)
        move.b  #$ff,overlay_flag_c415.l
        move.b  #$ff,overlay_flag_ceb0.l
        rts

srun_a_record_fields_5cc8_end:
        ifne    srun_a_record_fields_5cc8_end-$00ff5cfa
        fail    "SRUN_A record fields size/layout changed"
        endif
