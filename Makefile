VPATH = src
TARGETS = add1 add2 sum1 sum2 welcome

all: asm_io.o $(TARGETS)

asm_io.o: asm_io.asm
	nasm -f elf $< -o $@

driver.o: driver.c
	gcc -m32 -c $< -o $@

%: %.asm asm_io.o driver.o
	nasm -f elf -i src/ $< -o $@.o
	gcc -m32 driver.o asm_io.o $@.o -o $@

clean:
	rm -rf *.o $(TARGETS)
