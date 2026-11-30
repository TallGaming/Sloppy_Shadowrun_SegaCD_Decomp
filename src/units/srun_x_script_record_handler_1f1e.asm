; Shadowrun (Sega CD, Compile, 1996) -- SRUN_X script record handler
;
; Canonical identity: SRUN_X.P [0x1F1E, 0x1FA0), LBA 4672
; CPU/load mapping:    Main-CPU 68000; overlay runtime base $FF0000
; Runtime range:      $FF1F1E-$FF1FA0
; Entry evidence:     target of a validated 32-bit pointer in the 63-entry
;                     table at [0x16C2,0x17BE).
;
; The routine uses the helper at +0x2396 to validate the current script item,
; reads four fields from the cursor at $FFC40C into the supplied record at A1,
; advances the cursor, and updates two local status bytes. Unless the last field
; is $FFFFFFFF, it routes through the table at $FF1640 and calls +0x2148. It
; then invokes +0x2F2E with the local continuation at +0x22CE. Field meanings
; and higher-level script semantics remain unverified.

        org     $00ff1f1e

record_status_00ffc3bc         equ $00ffc3bc
script_cursor_00ffc40c         equ $00ffc40c
script_status_a_00ffc414       equ $00ffc414
script_status_b_00ffc415       equ $00ffc415
record_descriptor_00ff1fa0     equ $00ff1fa0
record_validation_00ff2396     equ $00ff2396
script_route_table_00ff1640    equ $00ff1640
script_dispatch_00ff2f2e       equ $00ff2f2e
record_route_00ff2148          equ $00ff2148
script_continue_00ff22ce       equ $00ff22ce
record_optional_sentinel       equ $ffffffff
record_status_mask             equ $0f
record_route_kind              equ 2
script_continue_kind           equ 3

srun_x_script_record_handler:
        move.b  #record_status_mask,(record_status_00ffc3bc).l
        lea.l   (record_descriptor_00ff1fa0).l,a1
        bsr.w   record_validation_00ff2396
        bcc.b   .read_record
        rts

.read_record:
        movea.l (script_cursor_00ffc40c).l,a0
        move.w  d0,$8(a1)
        move.w  (a0)+,$34(a1)
        move.w  (a0)+,$a(a1)
        move.w  (a0)+,d0
        addi.w  #$e000,d0
        move.w  d0,$e(a1)
        move.l  (a0)+,$3c(a1)
        move.l  a0,(script_cursor_00ffc40c).l
        move.b  #$ff,(script_status_a_00ffc414).l
        move.b  #$ff,(script_status_b_00ffc415).l
        cmpi.l  #record_optional_sentinel,$3c(a1)
        beq.b   .skip_optional_route
        lea.l   (script_route_table_00ff1640).l,a2
        move.b  #record_route_kind,d0
        bsr.w   script_dispatch_00ff2f2e
        movem.l a0,-(a7)
        movea.l a1,a0
        bsr.w   record_route_00ff2148
        movem.l (a7)+,a0

.skip_optional_route:
        lea.l   (script_continue_00ff22ce).l,a2
        move.b  #script_continue_kind,d0
        bsr.w   script_dispatch_00ff2f2e
        rts

srun_x_script_record_handler_end:
        ifne    srun_x_script_record_handler_end-$00ff1fa0
        fail    "SRUN_X script record handler size/layout changed"
        endif
