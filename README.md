# Dolphin, Phase 2

This is our assignment for the dolphin phase 2

# Tests
We have used manual tests, which can be compiled and run using the main.ml

For example to run test 2:
```dune exec dolphin -- compile --from-ast --phase 2 serialized-asts/Test\ 2\ -\ TypeMismatch.json```
And this output can be put inside program.ll and then run using
```clang runtime.c program.ll```

The tests in dolphin code are described in test.md, and is serialized inside serialized-asts