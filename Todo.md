## TODO

- [x] Regularize Initilization and dynamic symbolic execution(seed) -- for both reg and mem
    - Since current Trition default everything to zero -- we need everything to be symbolic

- [x] make sure BMC works appropriately when memory is envolved

- [x] Symbolic Read memory 
    - [x] Rewrite legacy register symbolizing technique to assignment form
    - [x] Using array (with assignment) to keep every read memory symbolized
        - [x] IMPORTANT: make sure the seed technique still works for array theory
            - or just discard it and rewrite a static one

- [x] Collect every written memory and assert them equal
    - [x] IMPORTANT: In BYTE form
    - [x] Next: igore the address collection from stack (consider the info in memory access class?)

- [x] More Instruction support

- [x] keystone -> clang
    - the keystone license is not appropriate for commercial, and is not as stable as clang

- [ ] more efficient path collecting algorithm