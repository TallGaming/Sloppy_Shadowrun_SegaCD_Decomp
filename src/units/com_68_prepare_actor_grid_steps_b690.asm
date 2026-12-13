; Build horizontal and vertical steps between actor records.
; Shadowrun actor records. Runtime bounds remain unproved.

        org     $00ffb690

actor_pool          equ     $00ffd000
step_buffer         equ     $0023e800
process_grid_input  equ     $00ff9924
grid_x              equ     $41
grid_y              equ     $42

com_68_prepare_actor_grid_steps_b690:
        ; The scheduler supplies A0. Byte $7F selects the other actor.
        clr.w   d0
        move.b  $7f(a0),d0
        mulu.w  #$80,d0
        addi.l  #actor_pool,d0
        movea.l d0,a1
        clr.w   $26(a0)
        clr.w   $28(a0)

        ; Store distances as words and directions as bytes.
        move.b  #4,$2c(a0)
        move.b  grid_x(a0),d0
        sub.b   grid_x(a1),d0
        bpl.b   store_horizontal
        neg.b   d0
        move.b  #8,$2c(a0)
store_horizontal:
        move.b  d0,$27(a0)
        move.b  #1,$2d(a0)
        move.b  grid_y(a0),d1
        sub.b   grid_y(a1),d1
        bpl.b   store_vertical
        neg.b   d1
        move.b  #2,$2d(a0)
store_vertical:
        move.b  d1,$29(a0)

        ; Emit one direction code per cell. Skip zero distances.
        lea.l   step_buffer.l,a1
        move.w  $26(a0),d6
        subq.w  #1,d6
        bmi.b   vertical_steps
        move.b  $2c(a0),d1
write_horizontal:
        move.b  d1,(a1)+
        dbra    d6,write_horizontal
vertical_steps:
        move.w  $28(a0),d6
        subq.w  #1,d6
        bmi.b   finish_steps
        move.b  $2d(a0),d1
write_vertical:
        move.b  d1,(a1)+
        dbra    d6,write_vertical
finish_steps:
        ; The alternate entry retains the new input state at $2D.
        move.b  #$10,(a1)
        move.b  #1,$2d(a0)
        move.l  #step_buffer,$3c(a0)
        jmp     process_grid_input.l
