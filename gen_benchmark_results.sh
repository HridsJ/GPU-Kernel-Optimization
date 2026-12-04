#!/usr/bin/env bash
set -euo pipefail

mkdir -p benchmark_results
for kernel in {0..6}; do
    ./build/sgemm "$kernel" | tee "benchmark_results/${kernel}_output.txt"
done
