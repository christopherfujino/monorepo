MKSHELL = bash

CC = `{echo "${CC:-bear --append -- clang}" }
C_VERSION = `{echo "${C_VERSION:-c23}"}
AR = llvm-ar
DEBUG_FLAGS = `{echo "${DEBUG_FLAGS:--g -O0}"}
# TODO: enable ASAN
LDFLAGS = `{echo "${LDFLAGS:-}"}

# TODO: GCC has -Wvla-larger-than=0 which will catch stack allocated VLAs
# (aVLA), but allow function parameters, as they decay to pointers
# static-lib-with-entrypoints.mkfile adds the include dir
CFLAGS = $DEBUG_FLAGS \
				-std=$C_VERSION \
				-Wall -Werror -Wextra -Wpedantic \
				-Wimplicit-fallthrough \
				$CFLAGS

DEPFILES = `{/bin/sh -c 'find . -name "*.d"'}

# Make this virtual target first so downstream can add other deps
all:V: $PROJECT.exe

<|cat $DEPFILES /dev/null

# vim: ft=make
