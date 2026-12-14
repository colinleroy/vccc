; Copyright (C) 2026 Colin Leroy-Mira <colin@colino.net>
TABV        := $FB5B
COUT        := $FDED
HOME        := $FC58
WNDLFT      := $20
WNDWDTH     := $21
WNDBTM      := $23
CV          := $25

BOOT_SECTORS_COUNT = *
.assert * = $800, error
.byte           1
.proc vccc2026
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
        ; Constrain scrollwindow to 1,0 10x13
        inc     WNDLFT
        lda     #10
        sta     WNDWDTH
        ; Go to line 1,
        lda     #1
        jsr     TABV
        ; And output 100 chars from the 8-chars string
        ldy     #100
:       ldx     #8
:       lda     christmas,x
        jsr     COUT
        dey
done:   beq     done          ; Fully done once Y=0
        dex
        bpl     :-            ; Next char or next string?
        bmi     :--
.endproc
.proc christmas
        .byte  'S'|$80,'A'|$80,'M'|$80,'T'|$80,'S'|$80,'I'|$80,'R'|$80,'H'|$80,'C'|$80
.endproc
