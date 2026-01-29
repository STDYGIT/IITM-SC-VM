# VMT 1.4

## Problem Statement

Write a `Makefile` that:

- Compiles `main.c` and `utils.c` into an executable named `app`. Name the step as `app`.
- If `app` is present it and source files and object files are not stale, it should not do anything.
- If the source files are changed, it should recompile the object files and link them to build `app`.
- If `app` is absent and object files are not changed, it should only link them, not re-compile.
- It should use intermediate steps `main.o` and `utils.o` to first compile each source file.
- This should be then used by `app` to link both object file into one executable.
- It should have a `clean` target that deletes `app` and all `*.o` files.
- Declare `clean` as `.PHONY` so that it is always run regardless of state.

## Sample Input

The following `main.c` and `utils.c` files will be created during evaluation:

`main.c`:

```c
#include <stdio.h>
void utils();
int main() {
    utils();
    printf("Hello from main\n");
    return 0;
}
```

`utils.c`:

```c
#include <stdio.h>
void utils() {
    printf("Hello from utils\n");
}
```

## Evaluation

- Your `Makefile` will be used by calling `make` (without any command line arguments) to build the executable and intermediate object files.
- We will call `make` multiple times with different scenarios, such as fresh/stale source files, fresh/stale object files, missing/present executable.

## Hint

Use the following variables in your `Makefile`:

```Makefile
CC = gcc
CFLAGS = -Wall -Werror -std=c99
```

Ensure `main.o` builds before `utils.o` through your `app` dependencies.

## Instructions

- Write your solution in `Makefile`.
- Do not write or modify `script.sh` created during evaluation.
