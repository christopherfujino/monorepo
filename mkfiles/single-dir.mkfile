_REPO_ROOT_DEFAULT = `{realpath "$PWD/../.."}
REPO_ROOT = `{echo "${REPO_ROOT:-${_REPO_ROOT_DEFAULT}}"}
<$REPO_ROOT/mkfiles/common.mkfile
MKSHELL = bash

$PROJECT.exe: main.o
	$CC $LDFLAGS $prereq -o $target

# Q attribute means do not print recipe before executing
phony_check:VQ:
	set -e
	if [[ -z "$PROJECT" ]]; then
		echo "Please set the \$PROJECT variable!" 2>&1
		false
	fi

%.o: %.c
	$CC $CFLAGS \
		-MT $target -MMD -MP -MF $stem.d \
		-c $stem.c -o $target

clean:V:
	rm -rf *.exe *.d *.o *.a compile_commands.json

# vim: ft=make
