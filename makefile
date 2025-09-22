CC=gcc
LUA=lua
CFLAGS=-O3 -s
LIBFLAG=-shared
LUA_INCDIR=.
LUA_LIBDIR=.
LZ4_INCDIR=.
LZ4_LIBDIR=.

LBASE_EXE=lbase.exe
LBASE_SRCS=lbase.c

MINILZ4_DLL=minilz4.dll
MINILZ4_SRCS=minilz4.c

L2E_SRCS=lua2exe.lua
L2E_EXE=lua2exe.exe

all: $(LBASE_EXE) $(MINILZ4_DLL) $(L2E_EXE)

.PHONY: clean all install

clean:
	rm $(L2E_EXE) $(LBASE_EXE) $(MINILZ4_DLL)

$(L2E_EXE): $(L2E_SRCS) $(LBASE_EXE)
	$(LUA) $< -b $(LBASE_EXE) -o $@ $<

$(LBASE_EXE): $(LBASE_SRCS)
	$(CC) $(CFLAGS) -o $@ $^ -I$(LUA_INCDIR) -L$(LUA_LIBDIR) -I$(LZ4_INCDIR) -L$(LZ4_LIBDIR) -llua -llz4

$(MINILZ4_DLL): $(MINILZ4_SRCS)
	$(CC) $(CFLAGS) $(LIBFLAG) -o $@ $^ -I$(LUA_INCDIR) -L$(LUA_LIBDIR) -I$(LZ4_INCDIR) -L$(LZ4_LIBDIR) -llua -llz4

install:
	cp $(MINILZ4_DLL) $(INST_BINDIR)/$(MINILZ4_DLL)
	cp $(LBASE_EXE) $(INST_BINDIR)/$(LBASE_EXE)
	cp $(L2E_EXE) $(INST_BINDIR)/$(L2E_EXE)
	@echo lua2exe installed in $(INST_BINDIR)
