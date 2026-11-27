; Shadowrun (Sega CD, Compile, 1996) -- SRUN_S.PRG exception-vector install
;
; Canonical identity: SRUN_S.PRG [0x0216, 0x0238), LBA 82
; CPU/load mapping:    Sub-CPU 68000; Program-RAM base $000000 (headerless PRG)
; Runtime range:      $000216-$000238
; Entry evidence:      the SR-mode initializer at $00016A calls it.
; Mapping evidence:    this headerless PRG accesses the Sub-CPU gate-array
;                      registers $FF8000-$FF81FF and the Sub-CPU Program-RAM
;                      routines at $5F10/$5F22/$5F3A; the main-CPU modules use
;                      $A1200E and a $00FF0000 relocation header. Runtime
;                      execution of SRUN_S has not been separately observed.
;
; The routine saves the current longwords at the exception-vector slots
; $00005F78 and $00005F36 into $0001020A and $0001020E, then installs the
; handlers at $00010238 and $00010248 in those slots. The handler meanings
; remain unverified.

        org     $000216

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
        ifne    install_exception_vectors_end-$000238
        fail    "SRUN_S exception-vector install size/layout changed"
        endif
