; Shadowrun Sega CD -- SRUN_A.P indirect record/flag handler
;
; Canonical range [0x55F6,0x5624), runtime $00FF55F6-$00FF5624.
; Entry 7 of the eight-longword table at +0x5008 selects this body.
; At +0x5000 the consumer scales D0 by four, loads A1 from the PC-indexed
; table at +0x5002, and JMPs through A1 at +0x5006.
;
; A1 names the local record at +0x5554. The preserved +0x314E helper
; decides whether the update proceeds: carry set returns without writes.
; Otherwise set the record's +$12 long and +$06 byte, then publish two
; overlay flags. Field names and helper meaning have not been established.
; Explicit .L operands and .B/.W branches preserve the original encodings.

        org     $00ff55f6

local_record            equ     $00ff5554
record_helper           equ     $00ff314e
overlay_flag_c414       equ     $00ffc414
overlay_flag_c415       equ     $00ffc415

srun_a_record_flags_55f6:
        lea.l   local_record.l,a1
        bsr.w   record_helper
        bcc.b   .update_record
        rts
.update_record:
        move.l  #$00080000,$0012(a1)
        move.b  #2,$0006(a1)
        move.b  #$ff,overlay_flag_c414.l
        move.b  #$ff,overlay_flag_c415.l
        rts

srun_a_record_flags_55f6_end:
        ifne    srun_a_record_flags_55f6_end-$00ff5624
        fail    "SRUN_A record/flag handler size/layout changed"
        endif
