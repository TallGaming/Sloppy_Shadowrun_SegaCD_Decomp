; Visit the corners and edge points of the current action window.
; BTL_11.D +$0E58, vector slot $10. The local point helper at $210EC2 is
; preserved separately. The actor and window values supply its coordinates.

        org     $00210e58

visit_action_area_points:
        movea.l $0021abda.l,a1
        clr.w   d2
        clr.w   d3
        move.b  $42(a1),d2
        move.b  $43(a1),d3
        move.w  $00ffce02.l,d4
        move.w  $00ffce04.l,d5
        bsr.w   $00210ec2
        move.w  d2,d4
        bsr.w   $00210ec2
        move.w  $00ffce02.l,d4
        add.w   $00ffce06.l,d4
        subq.w  #1,d4
        bsr.w   $00210ec2
        move.w  d3,d5
        bsr.w   $00210ec2
        move.w  $00ffce04.l,d5
        add.w   $00ffce08.l,d5
        subq.w  #1,d5
        bsr.w   $00210ec2
        move.w  d2,d4
        bsr.w   $00210ec2
        move.w  $00ffce02.l,d4
        bsr.w   $00210ec2
        move.w  d3,d5
        bsr.w   $00210ec2
        rts

visit_action_area_points_end:
        ifne    visit_action_area_points_end-visit_action_area_points-$6a
        fail    "action area point walk size changed"
        endif
