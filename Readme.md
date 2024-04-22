## Build
1. keystone

```
    pip install keystone-engine
```

2. Clang(optional)

The [asm2Byte](src/preProcess/asm2byte.py) version maybe used with [clang](https://clang.llvm.org/). We have initally tested it with version 14.0.0-1ubuntu1.1. Other versions are untested; you can try to use them, but YMMV.

3. Triton

[Triton](https://github.com/JonathanSalwan/Triton) relies on the following dependencies:

```
* libcapstone                >= 4.0.x   https://github.com/capstone-engine/capstone
* libboost      (optional)   >= 1.68
* libpython     (optional)   >= 3.6
* libz3                      >= 4.6.0   https://github.com/Z3Prover/z3
* libbitwuzla   (optional)   >= 0.2.x   https://github.com/bitwuzla/bitwuzla
* llvm          (optional)   >= 12
```

For ubuntu 20.04, run

```
$ git clone https://github.com/JonathanSalwan/Triton
$ cd Triton
$ mkdir build ; cd build
$ cmake ..
$ make -j3
$ sudo make install
```

Other platform are untested; you can try to use them, but YMMV.