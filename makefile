.PHONY: meta-build mesa-build

run: mesa-build
	./a.out

disasm: mesa-build
	dd if=a.out of=a.bin bs=1 skip=120
	objdump -b binary -D -m i386:x86-64 a.bin

mesa-build: meta-build
	./toy prg/mandelbrot.ezl
	chmod +x a.out
	
meta-build: compiler.ezl
	cezl compiler.ezl -o toy



