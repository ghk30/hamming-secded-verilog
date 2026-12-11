#!/usr/bin/env bash
# run.sh : compile and run one testbench with Icarus Verilog
# Usage:   ./run.sh tb_hamming74_enc        (or tb_hamming74, tb_secded)
# Output:  build/<tb>.vvp (compiled sim) and build/<tb>.vcd (waveform, open with Surfer)
set -euo pipefail

if [ $# -ne 1 ]; then
    echo "Usage: ./run.sh <testbench name>   e.g. ./run.sh tb_hamming74_enc"
    exit 1
fi

TB="$1"
cd "$(dirname "$0")"                 # always run from the repo root

if [ ! -f "tb/${TB}.v" ]; then
    echo "Error: tb/${TB}.v not found"
    exit 1
fi

mkdir -p build
iverilog -g2012 -Wall -o "build/${TB}.vvp" -s "${TB}" rtl/*.v "tb/${TB}.v"
vvp -n "build/${TB}.vvp"

echo "Waveform: build/${TB}.vcd   (open with: surfer build/${TB}.vcd)"
