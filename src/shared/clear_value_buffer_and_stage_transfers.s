; Clear the value buffer and stage two transfers.
; COM_10.P [0x5BC8,0x5BFE); 54 bytes in 31 overlays.
; The matched selected-record action calls this routine. The transfer helper
; and the destination buffers remain outside this source.

        org     $00ff5bc8

value_buffer          equ     $00203c00
transfer_source       equ     $0020e0c0

clear_value_buffer_and_stage_transfers:
        lea     value_buffer.l,a1
        move.w  #$1ff,d6
        clr.l   d1
.clear:
        move.l  d1,(a1)+
        dbra    d6,.clear
        ; Stage the existing transfer, then tail-call it for the cleared buffer.
        lea     transfer_source.l,a1
        move.w  #$9800,d0
        move.w  #$0cd0,d1
        bsr.w   clear_value_buffer_and_stage_transfers-$1bf8
        lea     value_buffer.l,a1
        move.w  #$5000,d0
        move.w  #$0400,d1
        bra.w   clear_value_buffer_and_stage_transfers-$1bf8

clear_value_buffer_and_stage_transfers_end:
        ifne    clear_value_buffer_and_stage_transfers_end-clear_value_buffer_and_stage_transfers-$36
        fail    "clear_value_buffer_and_stage_transfers size changed"
        endif
