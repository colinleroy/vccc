.PHONY: all clean

dist: vccc.po colinleroymira_apple2_asm_vc3-2025.zip

START_ADDR := 0x800

vccc_SOURCES := \
	vccc2025.s \

vccc_CLCFLAGS = -t apple2 \
	-C cfg/apple2-asm.cfg \
	-vm -m vccc.map --start-addr $(START_ADDR)

vccc.bin: $(vccc_SOURCES)
	cl65 -g -Wl --dbgfile,vccc.dbg -Ln vccc.lbl $(vccc_CLCFLAGS) -o $@ $^

vccc.po: vccc.bin
	dd if=$^ of=$@
	dd if=/dev/zero bs=1 count=$$((280*512-$$(du -b $^|cut -f1))) >> $@

ZIPNAME = colinleroymira_apple2_asm_vc3-2025
clean:
	rm -rf *.bin *.o *.map *.dbg *.lbl *.tr $(ZIPNAME) $(ZIPNAME).zip vccc.po

test: dist
	mame apple2c -flop1 vccc.po

$(ZIPNAME).zip: vccc.bin vccc.po vccc2025.s source-and-result.png file_id.diz
	mkdir -p $(ZIPNAME)
	cp $^ $(ZIPNAME)
	zip $@ $(ZIPNAME)/*
