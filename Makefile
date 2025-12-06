.PHONY: all clean

vccc_SOURCES := \
	vccc2025.s \

vccc_CLCFLAGS = -t apple2 \
	-C 3rdparty/apple2-asm.cfg \
	-vm -m vccc.map -u __EXEHDR__ apple2.lib

all: vccc.po

CLEANDISK = 3rdparty/ProDOS_2_4_3.po
vccc.po: vccc.bin
	cp $(CLEANDISK) $@; \
	java -jar 3rdparty/ac.jar -n $@ VCCC
	java -jar 3rdparty/ac.jar -p $@ VCCC.SYSTEM SYS < 3rdparty/loader.system; \
	for r in *.bin; do \
		java -jar 3rdparty/ac.jar -as $@ $$(basename $$r | sed "s/\.bin$///") BIN < $$r; \
	done; \

clean:
	rm -f *.bin *.o *.map *.dbg *.lbl *.tr vccc.po

vccc.bin: $(vccc_SOURCES)
	cl65 -g -Wl --dbgfile,vccc.dbg -Ln vccc.lbl $(vccc_CLCFLAGS) -o $@ $^

dist: test.po

test: all
	mame apple2c -flop1 vccc.po
