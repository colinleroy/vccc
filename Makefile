.PHONY: all clean

dist: vccc.po colinleroymira_apple2_asm_vc3-2025.zip

START_ADDR := 0x2000

vccc_SOURCES := \
	vccc2025.s \

vccc_CLCFLAGS = -t apple2 \
	-C 3rdparty/apple2-asm.cfg \
	-vm -m vccc.map --start-addr $(START_ADDR)

vccc.bin: $(vccc_SOURCES)
	cl65 -g -Wl --dbgfile,vccc.dbg -Ln vccc.lbl $(vccc_CLCFLAGS) -o $@ $^

CLEANDISK = 3rdparty/ProDOS_2_4_3.po
vccc.po: vccc.bin
	cp $(CLEANDISK) $@; \
	java -jar 3rdparty/ac.jar -p $@ VCCC.SYSTEM SYS $(START_ADDR) < $^

ZIPNAME = colinleroymira_apple2_asm_vc3-2025
clean:
	rm -rf *.bin *.o *.map *.dbg *.lbl *.tr $(ZIPNAME) $(ZIPNAME).zip vccc.po

test: dist
	mame apple2c -flop1 vccc.po

$(ZIPNAME).zip: vccc.bin vccc2025.s result.png source.png file_id.diz
	mkdir -p $(ZIPNAME)
	cp $^ $(ZIPNAME)
	zip $@ $(ZIPNAME)/*
