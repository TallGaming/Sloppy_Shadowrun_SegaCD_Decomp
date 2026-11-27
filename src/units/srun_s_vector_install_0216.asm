; Shadowrun (Sega CD, Compile, 1996) -- SRUN_S.PRG exception-vector install
;
; Canonical identity: SRUN_S.PRG [0x0216, 0x0238), LBA 82
; Runtime range:      $00FF0216-$00FF0238 (PRG load base $00FF0000)
; Entry evidence:      the SR-mode initializer at $FF016A calls it.
;
; The routine saves the current longwords at the exception-vector slots
; $00005F78 and $00005F36 into $0001020A and $0001020E, then installs the
; handlers at $00010238 and $00010248 in those slots. The handler meanings
; remain unverified.

        org     $00ff0216

vector_slot_a   equ     $00005f78
vector_slot_b   equ     $00005f36
saved_vector_a  equ     $0001020a
saved_vector_b  equ     $0001020e
handler_a       equ     $00010238
handler_b       equ     $00010248

install_exception_vectors:
        move.l  (vector_slot_a).w,(saved_vector_a).l
        move.l  (vector_slot_b).w,(saved_vector_b).l
        move.l  #handler_a,(vector_slot_a).w
        move.l  #handler_b,(vector_slot_b).w
        rts

install_exception_vectors_end:
        ifne    install_exception_vectors_end-$00ff0238
        fail    "SRUN_S exception-vector install size/layout changed"
        endif
