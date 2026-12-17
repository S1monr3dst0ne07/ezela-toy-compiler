.PHONY: run

run: a.out
	./a.out
	
a.out: compiler.ezl
	cezl compiler.ezl



