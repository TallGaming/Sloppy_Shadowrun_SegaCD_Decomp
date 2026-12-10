; Prepare selected-record status table data in six game overlays.
; Every mapped caller continues on the matched record-status path.
; The mapped helper reads the identical table as data. Bounds are unproven.

        org     $00ff7836

record_status_table           equ     $00ff7876
apply_record_status_table     equ     $00ff784c

prepare_record_status_table_com42_7836:
        ; Select status slot $1A and pass its table to the mapped helper.
        lea.l   record_status_table.l,a2
        move.w  #$1a,d0
        bra.b   apply_record_status_table

prepare_record_status_table_com42_7836_end:
        ifne    prepare_record_status_table_com42_7836_end-$00ff7842
        fail    "prepare_record_status_table_com42_7836 size changed"
        endif
