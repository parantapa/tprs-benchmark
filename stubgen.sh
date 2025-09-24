#!/bin/bash

set -Eeuo pipefail
trap 'echo "############ $BASH_COMMAND"' DEBUG

python -m nanobind.stubgen -m tprs_benchmark._my_ext_impl -O src/python/tprs_benchmark
