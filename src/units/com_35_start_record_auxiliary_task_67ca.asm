; Start a selected-record auxiliary-buffer task.
; COM_35.P [0x67CA,0x67F0), reached by a mapped action path. Pass the
; local descriptor to the existing setup helper. On carry clear, link
; the new record to A0, set the task byte and display word, and call the
; matched selected-record auxiliary-buffer helper. Descriptor and helper
; bounds remain unproven.

        org     $00ff67ca

task_descriptor         equ     $00ff67f0
existing_task_setup     equ     $00ff3be8
display_control_word    equ     $00ff678a
select_record_buffers   equ     $00ffb022

com_35_start_record_auxiliary_task_67ca:
        lea.l   task_descriptor.l,a1
        bsr.w   existing_task_setup
        bcc.b   .initialize
        rts

.initialize:
        move.l  a0,$30(a1)
        move.b  #$ff,$2c(a0)
        move.w  #$8280,display_control_word.l
        bsr.w   select_record_buffers
        rts

com_35_start_record_auxiliary_task_67ca_end:
        ifne    com_35_start_record_auxiliary_task_67ca_end-com_35_start_record_auxiliary_task_67ca-$26
        fail    "record auxiliary task size changed"
        endif
