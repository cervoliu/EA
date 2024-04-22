## TODO

- [ ] make sure BMC works appropriately when memory is envolved

- [ ] Symbolic Read memory 
    - [ ] Rewrite legacy register symbolizing technique to assignment form
    - [ ] Using array (with assignment) to keep every read memory symbolized
        - [ ] IMPORTANT: make sure the seed technique still works for array theory
            - or just discard it and rewrite a static one

- [ ] Collect every written memory and assert them equal
    - [ ] IMPORTANT: In BYTE form
    - [ ] Next: igore the address collection from stack (consider the info in memory access class?)

- [ ] keystone -> clang
    - the keystone license is not appropriate for commercial, and is not as stable as clang