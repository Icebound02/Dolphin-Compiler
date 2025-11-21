# Dolphin, Phase 5

This is our assignment for the dolphin phase 5

# Tests
We have used manual tests, which can be compiled and run using the main.ml

For example to run test 52:
```dune exec dolphin -- compile --phase 5 assignment-06-tests/test52\ -\ ReturnPaths.dlp ```
And this output can be put inside program.ll and then run using
```clang runtime/runtime.c runtime/stdlib.c program.ll```
and 
```./a.out ```
or oneliner:
```dune exec dolphin -- compile --phase 5  assignment-06-tests/test52\ -\ ReturnPaths.dlp > program.ll && clang runtime/runtime.c program.ll runtime/stdlib.c && ./a.out ```
All the tests can be found inside the assignment-06-tests folder

The tests in dolphin code are described in test.md, and is serialized inside serialized-asts