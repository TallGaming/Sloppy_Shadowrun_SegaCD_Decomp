; Use the two actor counters to select a reactivation path and refresh the record.
; Actor table slot $0B at COM_50.P +$89C6

        org     $00ff89c6

result                  equ     $21ad80
actor_class             equ     $21ad81
actor_count             equ     $21ac10
scene_number            equ     $ffbd22
scene_argument          equ     $ffbd08
stop_script             equ     $ffc415
find_actor              equ     $ff8ed4
actor_data              equ     $ff9f4c
actor_step              equ     $ff9264
update_actor_state      equ     $ff501a
update_direction_frame  equ     $ff5044
refresh_record          equ     $ff3f4a

com_50_reactivate_scene_actor_89c6:
        clr.b   result.l
        movea.l d0,a2
        move.b  (a2),d0
        bne.b   .lookup
        rts
.lookup:
        bsr.w   find_actor
        move.b  #1,d0
        tst.b   $79(a1)
        beq.b   .count
        move.b  #2,d0
        tst.b   $78(a1)
        beq.b   .count

; Only scene four with a zero argument permits the third result.
        cmpi.w  #4,scene_number.l
        bne.b   .reset_first
        tst.w   scene_argument.l
        bne.b   .reset_first
        cmpi.b  #10,$79(a1)
        beq.b   .reset_both
        move.b  #3,d0
        bra.b   .activate
.count:
        addq.w  #1,actor_count.l
.activate:
        move.b  d0,result.l
        move.b  $44(a1),actor_class.l
        movem.l a0-a1,-(a7)
        movea.l a1,a0
        clr.b   $3c(a0)
        bclr    #5,7(a0)
        move.l  #actor_data,$34(a0)
        move.w  #$100,$22(a0)
        move.l  #actor_step,2(a0)
        bsr.w   update_actor_state
        bsr.w   update_direction_frame
        bsr.w   refresh_record
        movem.l (a7)+,a0-a1
        move.b  #$ff,stop_script.l
.reset_both:
        move.b  #10,$79(a1)
.reset_first:
        move.b  #10,$78(a1)
        rts
