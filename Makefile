# Makefile for Amiga Hello World - Amiga 1200/4000 (Motorola 68060 default)
# Cross-compiler: m68k-amigaos-gcc

AMIGA_ROOT ?= /opt/amiga
CPU ?= 68060
CC = $(AMIGA_ROOT)/bin/m68k-amigaos-gcc
LD = $(AMIGA_ROOT)/bin/m68k-amigaos-gcc
RM = rm -f

# Compiler flags
# -O3: Maximum optimization
# -m$(CPU): Target Motorola CPU (default 68060; override with CPU=68040 if needed)
# -m68881: Use hardware FPU
# -noixemul: Use libnix instead of ixemul.library for better performance and compatibility
# -std=c99: C99 standard support
CFLAGS = -O3 -m$(CPU) -m68881 -noixemul -std=c99 -Isrc -I$(AMIGA_ROOT)/m68k-amigaos/ndk-include -D__AMIGA__

# Linker flags
LDFLAGS = -L$(AMIGA_ROOT)/lib -L$(AMIGA_ROOT)/m68k-amigaos/lib

# Output executable name
TARGET = helloworld.exe
BUILD_DIR = build

# Source files
SRC_DIR = src
C_SRCS = $(SRC_DIR)/main.c

# Object files from source
C_OBJS = $(BUILD_DIR)/main.o

# All object files
OBJS = $(C_OBJS)

# Default target
all: $(BUILD_DIR)/$(TARGET)
	@$(MAKE) post_build_tidy

$(TARGET): $(BUILD_DIR)/$(TARGET)

$(BUILD_DIR)/$(TARGET): $(OBJS) | $(BUILD_DIR)
	$(LD) $(CFLAGS) $(OBJS) $(LDFLAGS) -o $@

# Compile C source files
$(BUILD_DIR)/main.o: $(SRC_DIR)/main.c | $(BUILD_DIR)
	$(CC) $(CFLAGS) -c $< -o $@

$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

# Post-build tidy target
post_build_tidy: tidy

# Clean target
tidy:
	$(RM) $(OBJS)

clean: tidy
	$(RM) $(BUILD_DIR)/$(TARGET)
	rmdir --ignore-fail-on-non-empty $(BUILD_DIR) 2>/dev/null || true

.PHONY: all clean tidy post_build_tidy
