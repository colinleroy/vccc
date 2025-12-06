; Copyright (C) 2025 Colin Leroy-Mira <colin@colino.net>
;
; This program is free software; you can redistribute it and/or modify
; it under the terms of the GNU General Public License as published by
; the Free Software Foundation; either version 3 of the License, or
; (at your option) any later version.
;
; This program is distributed in the hope that it will be useful,
; but WITHOUT ANY WARRANTY; without even the implied warranty of
; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
; GNU General Public License for more details.
;
; You should have received a copy of the GNU General Public License
; along with this program. If not, see <http://www.gnu.org/licenses/>.

STAR     = $AA
CH       = $24
BASL     = $28
HOME     = $FC58
VTABZ    = $FC24

.proc vccc2025
        bit     $C082         ; Switch ROM in
        jsr     HOME          ; Clear screen
        ldx     #9            ; Init line 9, column is 0 from clear
        txa
        jsr     put_h_stars   ; And put the two left and right-most stars

next_byte:                    ; Each byte represents one line in the top-left quarter
        ldy     #9            ; Init column 9
        sty     CH

        sec                   ; Set carry so we draw the center vertical line
next_col:
        bcc     :+
        txa                   ; Get current line
        jsr     put_h_stars   ; First do left/right symmetry
        lda     mirror,x      ; mirror vertically
        jsr     put_h_stars   ; do the other couple, vertically
:       lsr     bytes,x       ; and check next bit from data
        dec     CH
        bne     next_col      ; Done at zero!

        dex                   ; Decrement line,
        bpl     next_byte     ; continue if >= 0

done:   bmi     done


; Input: line in A
put_h_stars:                  ; Draw two horizontally symmetrical stars
        jsr     VTABZ
        ldy     CH            ; First one on the left,
        lda     #STAR
        sta     (BASL),y

        lda     mirror,y      ; Mirror CH
        tay
        lda     #STAR         ; Second one on the right
        sta     (BASL),y
        rts

.endproc

.segment "DATA"

bytes:      .byte %00000000
            .byte %00000010
            .byte %01010001
            .byte %00110000
            .byte %01110010
            .byte %00001001
            .byte %00000100
            .byte %10010010
            .byte %01001001
            .byte %11111111

mirror:     .byte 18,17,16,15,14,13,12,11,10,9
