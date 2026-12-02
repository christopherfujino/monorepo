_REPO_ROOT_DEFAULT = `{realpath "$PWD/../.."}
REPO_ROOT = `{echo "${REPO_ROOT:-${_REPO_ROOT_DEFAULT}}"}
<$REPO_ROOT/mkfiles/common.mkfile
CFLAGS = $CFLAGS -I$PWD/include
MKSHELL = bash

$PROJECT.exe: bin/main.o lib/lib$PROJECT.a
	$CC $LDFLAGS $prereq -o $target

# Q attribute means do not print recipe before executing
# TODO: should we stamp this?
phony_check:VQ:
	set -e
	if [[ -z "$PROJECT" ]]; then
		echo "Please set the \$PROJECT variable!" 2>&1
		false
	fi

run:V: $PROJECT.exe
	"./${PROJECT}.exe"

bin/%.o: bin/%.c
	$CC $CFLAGS \
		-MT $target -MMD -MP -MF bin/$stem.d \
		-c bin/$stem.c -o $target

lib/%.o: lib/%.c
	$CC $CFLAGS \
		-MT $target -MMD -MP -MF lib/$stem.d \
		-c lib/$stem.c -o $target

# Downstream must add prereqs
lib/lib$PROJECT.a: phony_check
	_ARGS=""
	for arg in $prereq; do
		if [[ $arg != 'phony_check' ]]; then
			_ARGS="$arg $_ARGS"
		fi
	done
	$AR rcs $target $_ARGS

clean:V:
	rm -rf *.exe *.d *.o *.a compile_commands.json
	(cd bin && rm -f *.d *.o *.a)
	(cd lib && rm -f *.d *.o *.a)

# vim: ft=make
