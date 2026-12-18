
all: print.ezl putchar.ezl


%.ezl: %.bin
	python3 convert.py $< $@

%.bin: %.asm
	fasm $< $@


