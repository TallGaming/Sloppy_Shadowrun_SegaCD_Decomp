; Start a scene-record callback task.
; COM_23.P [0x2E3A,0x2E54) has mapped script and scene
; callers. Pass the verified callback entry immediately after this unit
; to the existing setup helper. On carry clear, link the returned A1
; record to A0 and set word +$22. The callback and helper remain separate;
; their effects and record bounds are not established here.

        org     $00ff2e3a

scene_record_callback   equ     $00ff2e54
existing_task_setup     equ     $00ff3064

begin_scene_record_callback_com23:
        lea.l   scene_record_callback.l,a1
        bsr.w   existing_task_setup
        bcc.b   .initialize
        rts

.initialize:
        move.l  a0,$30(a1)
        move.w  #$100,$22(a1)
        rts

begin_scene_record_callback_com23_end:
        ifne    begin_scene_record_callback_com23_end-begin_scene_record_callback_com23-$1a
        fail    "scene callback task size changed"
        endif
