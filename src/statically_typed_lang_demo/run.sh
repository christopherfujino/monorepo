#!/usr/bin/env bash

set -euo pipefail

PROJECT=stl
OCAMLRUNPARAM=b dune exec $PROJECT
