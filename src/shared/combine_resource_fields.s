; Combine two 48-byte fields in the task's resource record.
; SRUN_A.P [0x46BC,0x46FA); 62 bytes in 35 game images.
; A0+$0E points to the resource record. The helper calls and record bounds
; remain outside this source.

        org     $00ff46bc

combine_resource_fields:
        movea.l $0e(a0),a2
        movea.l a2,a3
        adda.l  #2,a2
        adda.l  #$32,a3
        move.w  #$2f,d0
        ; Add corresponding bytes, retaining byte-sized wraparound.
.add_fields:
        move.b  0(a3,d0.w),d1
        add.b   d1,0(a2,d0.w)
        dbra    d0,.add_fields
        adda.l  #$30,a3
        bsr.w   combine_resource_fields+$8a
        movea.l $0e(a0),a2
        adda.l  #$62,a2
        move.w  $08(a0),d0
        bra.w   combine_resource_fields+$100

combine_resource_fields_end:
        ifne    combine_resource_fields_end-combine_resource_fields-$3e
        fail    "combine_resource_fields size changed"
        endif
