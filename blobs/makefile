
all: print.ezl


%.ezl: %.bin
	python3 convert.py $< $@

%.bin: %.asm
	fasm $< $@


