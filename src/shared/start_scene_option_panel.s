; Register the scene selection task and read the panel position and resource fields.
; COM_42.P +$2C0A

        org     $00ff2c0a

script_cursor           equ     $ffba0c
panel_flags             equ     $ffb9bc
selection_task          equ     $ff2c96
register_task           equ     $ff3608
script_wait             equ     $ffba14
stop_script             equ     $ffba15
scene_mode              equ     $ffba48
first_layer             equ     $ff2eec
last_layer              equ     $ff2f0c
apply_layer             equ     $ff4152
begin_callback          equ     $ff2e36

start_scene_option_panel:
        move.b  #$f,panel_flags.l
        lea     selection_task.l,a1
        bsr.w   register_task
        bcc.b   .read
        rts
.read:
        movea.l script_cursor.l,a0
        move.w  d0,8(a1)
        move.w  (a0)+,$34(a1)
        move.w  (a0)+,$a(a1)
        move.w  (a0)+,d0
        addi.w  #$e000,d0
        move.w  d0,$e(a1)
        move.l  (a0)+,$3c(a1)
        move.l  a0,script_cursor.l
        move.b  #$ff,script_wait.l
        move.b  #$ff,stop_script.l

; The all-ones value skips the optional callback and its layer.
        cmpi.l  #$ffffffff,$3c(a1)
        beq.b   .last_layer
        cmpi.w  #2,scene_mode.l
        beq.b   .begin
        lea     first_layer.l,a2
        move.b  #2,d0
        bsr.w   apply_layer
.begin:
        movem.l a0,-(a7)
        movea.l a1,a0
        bsr.w   begin_callback
        movem.l (a7)+,a0
.last_layer:
        lea     last_layer.l,a2
        move.b  #3,d0
        bsr.w   apply_layer
        rts
