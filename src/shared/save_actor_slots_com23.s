; Save 52 bytes from each active actor with a slot below four. Resume mode one.
; COM_23.P +$27BE

        org     $00ff27be

script_cursor           equ     $ffb90c
actor_pool              equ     $ffc800
saved_slots             equ     $ffb700
saved_cursor            equ     $ffc6d4
phase                   equ     $ffb94a
scene_mode              equ     $ffb948
stop_script             equ     $ffb915
script_wait             equ     $ffb914

save_actor_slots_com23:
        lea     actor_pool.l,a1
        move.w  #47,d6
.scan:
        btst    #6,7(a1)
        beq.b   .next
        clr.w   d0
        move.b  $7a(a1),d0
        cmpi.b  #4,d0
        bcc.b   .next
        mulu.w  #$40,d0
        andi.l  #$ffff,d0
        lea     saved_slots.l,a3
        adda.l  d0,a3
        movea.l a1,a2
        adda.l  #$40,a2
        move.w  #51,d4
.copy:
        move.b  (a2)+,(a3)+
        dbra    d4,.copy
.next:
        adda.l  #$80,a1
        dbra    d6,.scan

; Resume the saved scene script after all 48 records.
        move.l  saved_cursor.l,d0
        move.l  d0,script_cursor.l
        clr.w   phase.l
        move.w  #1,scene_mode.l
        move.b  #$ff,stop_script.l
        move.b  #$ff,script_wait.l
        rts
