; Initialize a scene record from its stream and selected template.
; COM_23.P [0x4958,0x49B4), 92 bytes in two overlays. Read ten stream
; bytes into the original record fields, retaining the two discarded reads.
; Record byte +$7A selects a $40-byte template at $FFB700; copy its first
; 52 bytes to record +$40. Three existing helpers finish the scene-record
; setup. Record, stream and template bounds remain unproven.

        org     $00ff4958

scene_record_templates  equ     $00ffb700
existing_record_step_a  equ     $00ff5f2c
existing_record_step_b  equ     $00ff6060
existing_record_step_c  equ     $00ff6084

initialize_scene_record_from_table_com23:
        move.b  (a2)+,$7a(a0)
        move.b  (a2)+,$75(a0)
        move.b  (a2)+,$76(a0)
        move.b  (a2)+,$08(a0)
        move.b  (a2)+,$30(a0)
        move.b  (a2)+,$3d(a0)
        move.b  (a2)+,$7b(a0)
        move.b  (a2)+,d0
        move.b  (a2)+,d0
        move.b  (a2)+,$79(a0)
        clr.w   d0
        move.b  $7a(a0),d0
        mulu.w  #$40,d0
        andi.l  #$ffff,d0
        lea.l   scene_record_templates.l,a3
        adda.l  d0,a3
        move.w  #$33,d0
        movea.l a0,a4
        adda.l  #$40,a4

.copy_template:
        move.b  (a3)+,(a4)+
        dbra    d0,.copy_template
        bsr.w   existing_record_step_a
        bsr.w   existing_record_step_b
        bsr.w   existing_record_step_c
        rts

initialize_scene_record_from_table_com23_end:
        ifne    initialize_scene_record_from_table_com23_end-initialize_scene_record_from_table_com23-$5c
        fail    "scene record table setup size changed"
        endif
