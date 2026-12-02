; COM_68.P [2B80,2D6A), 490 bytes.
; Scene/grid stream command at validated table 161E slot 108. Preserve
; all transfer helpers, including separately provenance-blocked 2D74; this
; caller orchestrates overlay-specific grid and record resources. Header
; bytes FFC012..15 produce dimensions/origin consumed by maintained 21F6.
; Stage three resource-relative pointers, select command/record payloads
; from 210000-relative tables using FFC01A/1C, then register callbacks
; through local table A446 and state dispatcher 1C04. Optional record
; payload FFC018 uses FFFF sentinel. Finish by publishing stream status
; and polling preserved mailbox bit. The reviewed dimension producer and
; game-record table flow support inferred game ownership; helper/supplier
; meanings and runtime unknown. No helper or resource data is reconstructed.
        org $FF2B80
com_68_grid_scene_stream_setup_2b80:
        andi.l    #$ffff,d0
        addi.l    #$210000,d0
        movea.l   d0,a3
        move.w    ($ffc00a).l,d0
        lea       ($a0000).l,a1
        bsr.w     $ff2d74
        move.w    ($ffc00c).l,d0
        lea       ($9b000).l,a1
        bsr.w     $ff2d74
        move.w    ($ffc00e).l,d0
        lea       ($b0000).l,a1
        bsr.w     $ff2d74
        move.w    ($ffc010).l,d0
        lea       ($3c800).l,a1
        bsr.w     $ff2d6a
        lea       ($220000).l,a1
        move.w    #$0,d0
        move.w    #$2000,d1
        bsr.w     $ff41fa
        bsr.w     $ff0236
        lea       ($21b000).l,a1
        move.w    #$5000,d0
        move.w    #$800,d1
        bsr.w     $ff41fa
        bsr.w     $ff0236
        andi.b    #$bf,($ffc3e1).l
        move.w    #$4,d0
        bsr.w     $ff31e8
        bsr.w     $ff0236
        move.w    ($ffc008).l,d0
        lea       ($224000).l,a1
        adda.w    d0,a1
        move.l    a1,($ffcfb2).l
        lea       ($22c000).l,a1
        adda.w    d0,a1
        move.l    a1,($ffcfb6).l
        lea       ($21e000).l,a1
        adda.w    d0,a1
        move.l    a1,($ffcfba).l
; Publish scene-header grid dimensions and origin.
        clr.w     d0
        move.b    ($ffc012).l,d0
        move.w    d0,($21aba2).l
        move.b    ($ffc013).l,d0
        move.w    d0,($21aba4).l
        move.b    ($ffc014).l,d0
        move.w    d0,($21ab9e).l
        move.b    ($ffc015).l,d0
        move.w    d0,($21aba0).l
        movem.l   a3,-(a7)
        bsr.w     $ff21f6
        bsr.w     $ff0236
; Consume the additional scene stream operand.
        movea.l   ($ffc40c).l,a0
        move.w    (a0)+,d0
        move.l    a0,($ffc40c).l
        andi.l    #$ffff,d0
        addi.l    #$210000,d0
        movea.l   d0,a2
        move.w    ($ffc01a).l,d0
        lsl.w     #$2,d0
        move.l    (a2,d0.w),d0
        subi.l    #$210000,d0
        bsr.w     $ff1f50
        ori.b     #$8,($ffc3ec).l
        bsr.w     $ff0236
        move.b    #$1,($ffcebe).l
        movem.l   (a7)+,a3
        lea       ($ffa446).l,a1
        movea.l   $4(a1),a2
        move.w    ($ffc01c).l,d0
        lsl.w     #$2,d0
        move.l    (a3,d0.w),d0
        subi.l    #$210000,d0
        movem.l   a3,-(a7)
        bsr.w     $ff2db0
        movem.l   (a7)+,a3
        move.l    a3,d0
        subi.l    #$210000,d0
        swap      d0
        move.w    ($ffc018).l,d0
        cmpi.w    #$ffff,d0
        beq.s     .dispatch_record_states
        lea       ($ffa446).l,a1
        movea.l   $c(a1),a2
        bsr.w     $ff2db0
.dispatch_record_states:
        move.w    ($ffc016).l,d0
        andi.w    #$ff00,d0
        move.b    #$0,d0
        bsr.w     $ff1c04
        move.b    ($ffc017).l,d0
        lsl.w     #$8,d0
        move.b    #$1,d0
        bsr.w     $ff1c04
        move.w    #$102,d0
        bsr.w     $ff1c04
        move.b    #$0,($ffceb0).l
        lea       ($20d000).l,a1
        move.w    #$d000,d0
        move.w    #$250,d1
        bsr.w     $ff41fa
        move.b    #$ff,($ffc415).l
.wait_mailbox:
        btst      #$0,($a1200f).l
        bne.s     .wait_mailbox
        rts       
        ifne *-$FF2D6A
        fail "com_68_grid_scene_stream_setup_2b80 end mismatch"
        endif
