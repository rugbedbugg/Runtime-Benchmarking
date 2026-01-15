#!/usr/bin/env bash

RUNS=1000

bench() {
    BIN=$1
    total=0
    min=999999999
    max=0

    for i in $(seq 1 $RUNS); do
        time_us=$(
            ./$BIN | grep "Time" | awk '{print $3}'
        )

        total=$(echo "$total + $time_us" | bc)
        (( $(echo "$time_us < $min" | bc -l) )) && min=$time_us
        (( $(echo "$time_us > $max" | bc -l) )) && max=$time_us
    done

    avg=$(echo "scale=2; $total / $RUNS" | bc)

    echo "== $BIN =="
    echo "Runs : $RUNS"
    echo "Avg  : $avg µs"
    echo "Min  : $min µs"
    echo "Max  : $max µs"
    echo
}

bench bench_gcc
bench bench_asm

