## Build
1. keystone (optional)

```
    pip install keystone-engine
```

2. Clang

Our assembler version now use [clang](https://clang.llvm.org/). We have tested our implementation with version llvm 15. Other versions are untested; you can try to use them, but YMMV.

3. Triton

[Triton](https://github.com/GreenieQwQ/EA_Trition.git) relies on the following dependencies:

```
* libcapstone                >= 5.0.1   https://github.com/capstone-engine/capstone
* libboost      (optional)   >= 1.68
* libpython     (optional)   >= 3.6
* libz3                      >= 4.8.12  https://github.com/Z3Prover/z3
* libbitwuzla   (optional)   >= 0.2.x   https://github.com/bitwuzla/bitwuzla
* llvm                       >= 15
```

For ubuntu 22.04, run

```
$ git clone https://github.com/GreenieQwQ/EA_Trition.git
$ cd Triton
$ mkdir build ; cd build
$ cmake ..
$ make -j3
$ sudo make install
```

Note: maybe simply run  `python setup.py build` and copy the built python stubs to your python enviroment root also do the job (reference `EA_Trition/fastbuild.sh`).

Note2: note that the capstone version is 5.0.1. And maybe you should run

```
    $ ln -s /usr/lib/libcapstone.so.5 /usr/lib/x86_64-linux-gnu/libcapstone.so
```

to manually link capstone with the runtime library.

Other platform are untested; you can try to use them, but YMMV.

## How to Check Equivalence

First, change the current directory to the root of the EA project. Then run

```
    $ ./run.sh -f1 <ASM_FILE1> -f2 <ASM_FILE2> 
```

For example, try

```
    $ ./run.sh -f1 data/inEqTests/p7.s -f2 data/inEqTests/p7_add1.s
```

or

```
    $ ./run.sh -f1 data/memoryTests/sumArray.s -f2 data/memoryTests/sumArray_inEq.s 
```

with memory involved.

### Note

The `run.sh` simply expands to

```shell
export PYTHONPATH="src/preProcess":$PYTHONPATH
export PYTHONPATH="src/symbolic_engine":$PYTHONPATH
python src/main.py $@
```

which means that you can simply set the enviroment variable `PYTHONPATH` with the **absolute path** of `src/preProcess` and `src/symbolic_engine`, then you can run `main.py` everywhere.

### Options

```
    options:
    -h, --help            show this help message and exit
    --bound BOUND, -b BOUND
                            Equivalence checking bound (default: 4)
    --file1 FILE1, -f1 FILE1
                            The first asm file
    --file2 FILE2, -f2 FILE2
                            The second asm file
    --smtTimeout SMTTIMEOUT, -st SMTTIMEOUT
                            SMT timeout in milliseconds (default: 0 -- no timeout)
    --directByte, -db     Prompt that the asm files are in byte form instead of strings (default off).
    --stackArray, -sa     Use independent array to model stack (default off).
    --cexPath CEXPATH, -cp CEXPATH
                            The path for counterexample file (json format)
    --retReg RETREG, -rr RETREG
                            The name of return register (default x0, example: -rr x1).
```

## How to Generate testcases
First, change the current directory to the root of the EA project. Then run

```
    $ ./gen.sh -f <ASM_FILE> -tc <OUTPUT_FILE> 
```
where <ASM_FILE> refers to the file on which you want to generate testcases, and <OUTPUT_FILE> is the location of genrated testcases, in json format by now.

For example, try
```
./gen.sh -f /home/q1w2e3r4/EA/EA/data/memoryTests/sumArray.s -tc tc.txt
```

Note and Options are nearly the same as the Part "How to Check Equivalence".

## AArch64 semantics reference

For AArch64 semantics, reference [this doc](docs/ISA_v82A_A64_xml_00bet3.2_OPT.pdf).
