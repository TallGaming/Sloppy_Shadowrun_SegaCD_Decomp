; COM_68.P [8382,83DE), A446 dispatch slot 9 at A46A.
; D0 high word selects a 21xxxx table; low bytes provide width/state.
; Select a four-byte row by FFC04A, publish coordinate words and saved
; coordinate bytes, then tail-branch to preserved loader 21F6.
; Maintained 21CA supplies the same state through stream words;
; 238E saves coordinates and A4D4 consumes the saved cell word.
; Game ownership inferred; field meanings/supplier/runtime unknown.
        org $FF8382
load_packed_grid_state:
        move.w d0,d1
        swap d0
        andi.l #$FFFF,d0
        addi.l #$210000,d0
        movea.l d0,a1
        move.w d1,d2
        lsr.w #8,d1
        andi.w #$FF,d2
        move.w d1,($21ABA2).l
        move.w d2,($21ABA4).l
        move.w ($FFC04A).l,d2
        lsl.w #2,d2
        clr.w d1
        move.b (a1,d2.w),d1
        move.w d1,($21AB9E).l
        move.b d1,($FFC014).l
        move.b $1(a1,d2.w),d1
        move.w d1,($21ABA0).l
        move.b d1,($FFC015).l
        move.w $2(a1,d2.w),($FFBFE4).l
        bra.w $FF21F6
        ifne *-$FF83DE
        fail "COM_68 packed grid state load end mismatch"
        endif
