clang -c -target aarch64-none tmpAsm.s -o tmpObj.o -march=armv8.1-a
llvm-objdump-15 --arch-name=aarch64 -d tmpObj.o
