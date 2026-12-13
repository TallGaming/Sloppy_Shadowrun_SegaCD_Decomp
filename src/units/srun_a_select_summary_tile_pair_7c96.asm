; Look up a tile pair index for the selected record summary.
; Shadowrun script and record logic. Runtime bounds remain unverified.

        org     $00ff7c96

summary_indices     equ     $00ff72e6
write_tile_pair     equ     $00ff7e62

srun_a_select_summary_tile_pair_7c96:
        ; Both summary paths supply D0.W. Replace its low byte only.
        lea.l   summary_indices.l,a1
        move.b  (a1,d0.w),d0
        bra.w   write_tile_pair
