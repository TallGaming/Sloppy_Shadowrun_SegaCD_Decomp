; Shadowrun Sega CD -- SRUN_A.P script-text page copy/fill helper at +0xAE92
;
; Canonical [0xAE92,0xAEC0), runtime $00FFAE92-$00FFAEC0. The sole incoming
; call is from the matched script-text stream handler +0xADBE at +0xAE36,
; on its $26 page-control path. This helper copies 160 bytes from $237780 to
; $237740, then writes the 32-longword pattern $80008000 at $237840. The
; caller's local glyph-buffer setup and control path support inferred
; game-specific ownership. The Word RAM layout and fill-pattern meaning and
; runtime behavior remain unknown.
;
; Exact bytes and the complete aligned instruction signature each occur once
; across the 46 hash-verified executable-bearing files.

        org     $00ffae92

page_copy_source       equ     $00237780
page_copy_destination  equ     $00237740
page_fill_destination  equ     $00237840
page_fill_pattern      equ     $80008000

srun_a_script_text_page_copy_fill_ae92:
        lea     page_copy_source,a2
        lea     page_copy_destination,a3
        move.w  #$009f,d4

.copy_longwords:
        move.l  (a2)+,(a3)+
        dbf     d4,.copy_longwords

        lea     page_fill_destination,a2
        move.w  #$001f,d4
        move.l  #page_fill_pattern,d0

.fill_longwords:
        move.l  d0,(a2)+
        dbf     d4,.fill_longwords
        rts

srun_a_script_text_page_copy_fill_ae92_end:
        ifne    srun_a_script_text_page_copy_fill_ae92_end-$00ffaec0
        fail    "SRUN_A script-text page copy/fill helper size/layout changed"
        endif
