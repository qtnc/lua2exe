package = "lua2exe"
version = "1.0-1"
source = {
   url = "git+https://fa09b5dec39d3a5af78f331777767c2f9c055a60@github.com/QuentinC-Github/lua2exe.git"
}
description = {
   summary = "## What is lua2exe ? As his name suggests, lua2exe convert a serie of lua scripts into a standalone executable.",
   detailed = [[
## What is lua2exe ?
As his name suggests, lua2exe convert a serie of lua scripts into a standalone executable.
The generated executable still need lua shared library, lua54.dll on windows.]],
   homepage = "*** please enter a project homepage ***",
   license = "*** please specify a license ***"
}
dependencies = {
   "lua >= 5.4",
   "luafilesystem",
}
external_dependencies = {
   LZ4 = {
      library = "lz4",
      header = "lz4.h",
   },
}
build = {
   type = "make",
   build_variables = {
      CFLAGS="$(CFLAGS)",
      LIBFLAG="$(LIBFLAG)",
      LUA_LIBDIR="$(LUA_LIBDIR)",
      LUA_BINDIR="$(LUA_BINDIR)",
      LUA_INCDIR="$(LUA_INCDIR)",
      LUA="$(LUA)",
      LZ4_INCDIR="$(LZ4_INCDIR)",
      LZ4_LIBDIR="$(LZ4_LIBDIR)",
   },
   install_variables = {
      INST_PREFIX="$(PREFIX)",
      INST_BINDIR="$(BINDIR)",
      INST_LIBDIR="$(LIBDIR)",
      INST_LUADIR="$(LUADIR)",
      INST_CONFDIR="$(CONFDIR)",
   },
}
