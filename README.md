
# Ezela toy compiler
This is a toy compiler for a small subset of the [Ezela](https://sr.ht/~zevvi/Ezela/) programming written itself in Ezela. 
My main goal in constructing this compiler was to get the mandelbrot renderer program under `prg/mandelbrot.ezl` to run. 
Compilation happens single-pass, without an AST, directly from source to linux x86-64 machine code.
The implementation is concentrated in `compiler.ezl` and only takes up about 1000 lines.

### Running
To run the titular mandelbrot example, either use the provided makefile (provided cezl is installed on your system), or:
``` bash
git clone https://git.sr.ht/~zevvi/cezl
cd cezl/
./configure
make
cp build/cezl ../base
cd ../
./base compiler.ezl -o toy
./toy prg/mandelbrot.ezl
chmod +x a.out
./a.out
```

### Features
The following features are implemented:
- full integer and floating-point arithmetic/relational expressions
- integer and floating pointer literals
- global named variables (global due to lack of scoping)
- basic type checking and coercion
- for loops, if statements and break
- builtin functions, `print(int)` and `putchar(char)` (not part of baseline Ezela)
- string literals and pointer types
- array index read (lvalues are not present, so no array write)
- post-increment
- naive elf header generation (no sections; position-dependent RWX load segment)



