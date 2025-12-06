.PHONY: all clean

START_ADDR := 0x2000

vccc_SOURCES := \
	vccc2025.s \

vccc_CLCFLAGS = -t apple2 \
	-C 3rdparty/apple2-asm.cfg \
	-vm -m vccc.map --start-addr $(START_ADDR)

all: vccc.po

CLEANDISK = 3rdparty/ProDOS_2_4_3.po
vccc.po: vccc.bin
	cp $(CLEANDISK) $@; \
	java -jar 3rdparty/ac.jar -p $@ VCCC.SYSTEM SYS $(START_ADDR) < vccc.bin

clean:
	rm -f *.bin *.o *.map *.dbg *.lbl *.tr vccc.po

vccc.bin: $(vccc_SOURCES)
	cl65 -g -Wl --dbgfile,vccc.dbg -Ln vccc.lbl $(vccc_CLCFLAGS) -o $@ $^

dist: test.po

test: all
	mame apple2c -flop1 vccc.po
