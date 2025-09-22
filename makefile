ifeq ($(OS),Windows_NT)
EXT_DLL=.dll
EXT_EXE=.exe
else
EXT_DLL=.so
EXT_EXE=
endif

ifeq ($(mode),release)
NAME_SUFFIX=
DEFINES += RELEASE
COPTFLAGS=-s -O3
else
NAME_SUFFIX=d
DEFINES += DEBUG
COPTFLAGS=-g
endif

OBJDIR=obj$(NAME_SUFFIX)/
CC=gcc
LUA=lua
CFLAGS=$(addprefix -D,$(DEFINES)) $(COPTFLAGS)
LDFLAGS=-llz4 -llua

LBASE_EXE=lbase$(NAME_SUFFIX)$(EXT_EXE)
LBASE_SRCS=lbase.c
LBASE_OBJS=$(addprefix $(OBJDIR),$(LBASE_SRCS:.c=.o))

MINILZ4_DLL=minilz4$(NAME_SUFFIX)$(EXT_DLL)
MINILZ4_SRCS=minilz4.c
MINILZ4_OBJS=$(addprefix $(OBJDIR),$(MINILZ4_SRCS:.c=.o))

L2E_SRCS=lua2exe.lua
L2E_EXE=lua2exe$(NAME_SUFFIX)$(EXT_EXE)

all: $(LBASE_EXE) $(MINILZ4_DLL) $(L2E_EXE)
.PHONY: clean all

clean:
	rm -r $(OBJDIR)
	rm $(L2E_EXE) $(LBASE_EXE) $(MINILZ4_DLL)

$(L2E_EXE): $(L2E_SRCS) $(LBASE_EXE)
	$(LUA) $< -b $(LBASE_EXE) -o $@ $<

$(LBASE_EXE): $(LBASE_OBJS)
	$(CC) $(CFLAGS) -o $@ $^ $(LDFLAGS)

$(MINILZ4_DLL): $(MINILZ4_OBJS)
	$(CC) $(CFLAGS) -shared -o $@ $^ $(LDFLAGS)

$(OBJDIR)%.o: %.c $(wildcard %.h)
	mkdir -p $(dir $@)
	$(CC) $(CFLAGS) -c -o $@ $<
