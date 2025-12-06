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

STAR        := $AA
CH          := $24
BASL        := $28
HOME        := $FC58
VTABZ       := $FC24

.segment "DATA"

data:       .byte %11111111   ; Each byte represents one line in the top-left quarter
            .byte %11111101
            .byte %10101110
            .byte %11001111
            .byte %10001101
            .byte %11110110
            .byte %11111011
            .byte %01101101
            .byte %10110110
            .byte %00000000

mirror:     .byte 18,17,16,15 ; Mirror (0-9 => 18-9)
            .byte 14,13,12,11
            .byte 10,9

.segment "CODE"

.proc vccc2025
        jsr     HOME          ; Clear screen (we expect ROM to be paged in)
        ldx     #9            ; Init line 9, column is 0 from clear
        jsr     put_h_stars_x ; And put the two left and right-most stars

next_line:
        ldy     #9            ; Init column 9
        sty     CH
                              ; Carry clear here
next_col:
        bcs     :+
        jsr     put_h_stars_x ; First do left/right symmetry
        lda     mirror,x      ; mirror vertically
        jsr     put_h_stars_a ; do the other couple, vertically
:       lsr     data,x        ; Get next bit from data to carry
        dec     CH
        bne     next_col      ; Done at zero!

        dex                   ; Decrement line,
        bpl     next_line     ; continue if >= 0
        rts

put_h_stars_x:
        txa                   ; Get current line
put_h_stars_a:                ; Draw two horizontally symmetrical stars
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
