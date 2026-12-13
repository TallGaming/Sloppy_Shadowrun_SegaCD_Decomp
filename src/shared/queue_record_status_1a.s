; Use the indexed scene descriptor for status slot $1A.
; COM_23.P +$7420, COM_24.P +$7420

        org     $00ff7420

scene_descriptors       equ     $00ff7460
install_status          equ     $00ff7436

queue_record_status_1a:
        lea     scene_descriptors.l,a2
        move.w  #$1a,d0
        bra.b   install_status
