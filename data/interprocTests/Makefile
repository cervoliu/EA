# 编译器与工具链
CC = aarch64-linux-gnu-gcc
LD = aarch64-linux-gnu-ld
AR = aarch64-linux-gnu-ar
NM = aarch64-linux-gnu-nm
OBJDUMP = aarch64-linux-gnu-objdump

# 编译参数
CFLAGS = -march=armv8.2-a -Iinclude -ffunction-sections -fdata-sections -fPIC
LDFLAGS = --gc-sections

SRC := $(wildcard src/*.c)
OBJ := $(patsubst src/%.c, bin/%.o, $(SRC))

STATIC_LIB = lib/libmymath.a
SHARED_LIB = lib/libmymath.so

# 获取函数名
FUNCS := $(shell \
  if [ -d bin ] && [ -n "$(wildcard bin/*.o)" ]; then \
    $(NM) -g --defined-only bin/*.o 2>/dev/null | awk '$$2 == "T" { print $$3 }' | sort -u; \
  fi)

ELF := $(addprefix bin/, $(addsuffix .elf, $(FUNCS)))
ASM := $(addprefix asm/, $(notdir $(OBJ:.o=.s)))

.PHONY: all obj static shared elf asm clean debug

all: obj static shared asm
	@$(MAKE) elf

debug:
	@echo "SRC files: $(SRC)"
	@echo "OBJ files: $(OBJ)"
	@echo "Functions: $(FUNCS)"

obj: $(OBJ)

bin/%.o: src/%.c
	@mkdir -p bin
	$(CC) $(CFLAGS) -c $< -o $@

static: $(STATIC_LIB)

$(STATIC_LIB): $(OBJ)
	@mkdir -p lib
	$(AR) rcs $@ $^

shared: $(SHARED_LIB)

$(SHARED_LIB): $(OBJ)
	@mkdir -p lib
	$(CC) -shared -o $@ $^

asm: $(ASM)

asm/%.s: bin/%.o
	@mkdir -p asm
	$(OBJDUMP) -d $< > $@

elf: $(ELF)

bin/%.elf: $(STATIC_LIB)
	@mkdir -p bin
	$(LD) $(STATIC_LIB) -e $* $(LDFLAGS) -o $@

clean:
	rm -rf bin lib asm