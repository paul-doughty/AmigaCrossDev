# Hello World Amiga Build

This is a simple hello world boilerplate for building an Amiga executable using an m68k Amiga cross-toolchain.

## Requirements

- GNU Make
- Amiga m68k cross-toolchain installed under `/opt/amiga`

## Build

```sh
make
```

This will compile `src/main.c` into `build/helloworld.exe`.

The build runs an automatic post-build tidy step to remove intermediate object files.

## Clean

```sh
make clean
```

Removes compiled objects and executable.

```sh
make tidy
```

Removes only object files.

## Output

- `build/helloworld.exe`
