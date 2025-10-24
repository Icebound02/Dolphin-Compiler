# Dolphin, Phase 3

This is our assignment for the dolphin phase 3

# Tests
We have used manual tests, which can be compiled and run using the main.ml

For example to run test 2:
```dune exec dolphin -- compile --phase 3 assignment-05-tests/test2.dlp```
And this output can be put inside program.ll and then run using
```clang runtime.c program.ll```
and 
```./a.out ```
All the tests can be found inside the assignment-05-tests folder

The tests in dolphin code are described in test.md, and is serialized inside serialized-asts