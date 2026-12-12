; States 4 and 5 publish a zero-based action mode and select the record value from a type table.
; COM_23.P +$6018, COM_24.P +$6018

        org     $00ff6018

action_fields           equ     $00ffb87e
action_tables           equ     $00ffc5d0

set_scene_action_mode_com23:
        move.b  $7b(a0),d0
        lsl.w   #8,d0
        move.b  $3c(a0),d0
        subq.b  #1,d0
        move.w  d0,action_fields.l
        move.l  #$2b000,$ffb880.l
        bset    #5,$ffb852.l

; The table uses the original mode as an eight-byte entry index.
        clr.w   d0
        move.b  8(a0),d0
        lsl.w   #2,d0
        movea.l action_tables.l,a2
        movea.l (a2,d0.w),a2
        clr.w   d0
        move.b  $3c(a0),d0
        lsl.w   #3,d0
        move.w  6(a2,d0.w),d0
        move.w  d0,$32(a0)
        rts
