; Copyright (C) 2026 Colin Leroy-Mira <colin@colino.net>
MON_VTAB    := $FC22
COUT        := $FDED
HOME        := $FC58
WNDLFT      := $20
WNDWDTH     := $21
WNDBTM      := $23
CV          := $25

BOOT_SECTORS_COUNT = *
.assert * = $800, error
.byte           1
.proc vccc2025
        ; Clear screen, set CH=CV=0 - only needed on Apple ][+
        jsr     HOME
        ; Constrain scrollwindow to 0,0 12x13
        ldx     #13
        stx     WNDBTM
        dex
        stx     WNDWDTH
        ; Insert + signs on whole scrollwindow
        lda     #('+'|$80)
        ldy     #(12*13)
:       jsr     COUT
        dey
        bne     :-
        ; Now CH=0 because we wrote the whole scrollwindow
        ; Go to line 1,
        iny
        sty     CV
        ; Constrain scrollwindow to 1,0 10x13
        sty     WNDLFT
        dex
        dex
        stx     WNDWDTH
        ; X=10, exactly how many times we need to output CHRISTMAS
        ; Set BASL
        jsr     MON_VTAB
        ; And output
:       ldy     #8
:       lda     christmas,y
        jsr     COUT
        dey
        bpl     :-
        dex
        bpl     :--
        ; Special-case last character
        lda     #'C'|$80
        jsr     COUT
done:   bne     done
.endproc
.proc christmas
        .byte  'S'|$80,'A'|$80,'M'|$80,'T'|$80,'S'|$80,'I'|$80,'R'|$80,'H'|$80,'C'|$80
.endproc
