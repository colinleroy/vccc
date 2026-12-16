; Copyright (C) 2026 Colin Leroy-Mira <colin@colino.net>
TABV        := $FB5B
COUT        := $FDED
HOME        := $FC58
WNDLFT      := $20
WNDWDTH     := $21

BOOT_SECTORS_COUNT = *
.assert * = $800, error
.byte           1
.proc vccc2026
        jsr     HOME          ; Clear screen, set CH=CV=0 - for Apple ][+

        ldx     #12           ; Constrain scrollwindow to 12 chars wide
        stx     WNDWDTH

        ldy     #(12*12)      ; Insert 12x12 + signs
:       lda     #('+'|$80)
        jsr     COUT
        tya                   ; We'll exit the loop with A=1 which
        dey                   ; we'll reuse later
        bne     :-
        ; Now CH=0 because we wrote the whole scrollwindow
        sta     WNDLFT        ; Constrain scrollwindow to 1-11
        ldy     #10
        sty     WNDWDTH

        jsr     TABV          ; Go to line 1 using our A=1 from before
        ldy     #(10*10)      ; And output 10x10 chars from the 8-chars string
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
