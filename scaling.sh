#!/bin/bash
# scaling.sh - main performance measurement for the final report
# 4 versions x 1/2/4/8 threads on the 4K BBB frame.
# For each config: cool-down check, warm-up run, then perf stat -r 5 (5 timed runs).
# Raw perf output -> results/scaling/<version>_<N>t.txt
# Summary table   -> results/scaling/summary.txt   (median + range ms/frame, per-frame counters)
# Thermal log     -> results/scaling/thermal_log.txt
# Usage: ./scaling.sh [path/to/frame4k.png]

set -u
FRAME=${1:-results/correctness/images/frame4k_3840x2160.png}
ITERS=250          # same for every config; fastest config still runs > 2 s
RUNS=5
REF=14409462579297467487
OUT=results/scaling
EVENTS=task-clock,cycles:u,instructions:u,cache-references:u,cache-misses:u,context-switches,cpu-migrations

mkdir -p "$OUT"
make -s sobel_optimized sobel_pool sobel_tiles sobel_combined || exit 1

if [ "$(cat /proc/sys/kernel/perf_event_paranoid)" -gt 1 ]; then
	echo "WARNING: perf_event_paranoid > 1, context-switches/cpu-migrations may read 0."
	echo "         Run: sudo sysctl kernel.perf_event_paranoid=1   (then rerun this script)"
	exit 1
fi

THERM=$OUT/thermal_log.txt
SUM=$OUT/summary.txt
: > "$THERM"
printf "%-10s %-3s %-10s %-8s %-8s %-9s %-5s %-10s %-10s %-9s %-6s %-7s %-6s %s\n" \
	version thr median_ms min_ms max_ms vs_base IPC instr/f_M cyc/f_M miss/f_K CPUs ctxsw migr checksums | tee "$SUM"

declare -A BASE   # baseline median per thread count, for the speedup column

# value of an event from perf's output; matches "cycles" and "cycles:u" alike
get() { awk -v e="$1" '{n=$2; sub(/:.*/,"",n)} n==e {gsub(",","",$1); print $1; exit}' "$2"; }

for v in optimized pool tiles combined; do
	for t in 1 2 4 8; do
		name=${v}_${t}t
		f=$OUT/$name.txt

		# wait until the Pi has cooled below 60 C so every config starts in similar conditions
		while [ "$(vcgencmd measure_temp | grep -o '[0-9]*' | head -1)" -ge 60 ]; do sleep 10; done
		echo "BEFORE $name $(date +%T) $(vcgencmd measure_temp) $(vcgencmd get_throttled)" >> "$THERM"

		./sobel_$v --iterations 50 --threads $t --input "$FRAME" > /dev/null          # warm-up (not recorded)
		perf stat -r $RUNS -e $EVENTS ./sobel_$v --iterations $ITERS --threads $t --input "$FRAME" > "$f" 2>&1

		echo "AFTER  $name $(date +%T) $(vcgencmd measure_temp) $(vcgencmd get_throttled)" >> "$THERM"

		# ms/frame from each of the 5 runs (printed by bench.cpp's in-program timer)
		ms=$(grep -o 'ms_per_frame=[0-9.]*' "$f" | cut -d= -f2 | sort -n)
		med=$(echo "$ms" | sed -n 3p); min=$(echo "$ms" | head -1); max=$(echo "$ms" | tail -1)
		[ "$v" = optimized ] && BASE[$t]=$med

		# all 5 checksums must match the reference
		bad=$(grep -o 'checksum=[0-9]*' "$f" | cut -d= -f2 | grep -vc "^$REF$")
		[ "$bad" -eq 0 ] && ck="OK" || ck="FAIL($bad)"

		# perf -r reports the mean over the 5 runs; divide by iterations for per-frame values
		cyc=$(get cycles "$f"); ins=$(get instructions "$f"); miss=$(get cache-misses "$f")
		cs=$(get context-switches "$f"); mig=$(get cpu-migrations "$f")
		cpus=$(awk '/task-clock/ {for(i=1;i<=NF;i++) if($i=="CPUs") print $(i-1)}' "$f")

		awk -v v=$v -v t=$t -v med=$med -v min=$min -v max=$max -v b=${BASE[$t]} \
		    -v cyc=$cyc -v ins=$ins -v miss=$miss -v n=$ITERS -v cpus=$cpus -v cs=$cs -v mig=$mig -v ck=$ck 'BEGIN {
			printf "%-10s %-3s %-10.3f %-8.3f %-8.3f %-9.3f %-5.2f %-10.2f %-10.2f %-9.1f %-6s %-7s %-6s %s\n",
				v, t, med, min, max, b/med, ins/cyc, ins/n/1e6, cyc/n/1e6, miss/n/1e3, cpus, cs, mig, ck }' | tee -a "$SUM"
	done
done

echo
echo "Done. Summary: $SUM   Raw perf: $OUT/*_Nt.txt   Thermal: $THERM"
echo "Restore the perf setting with: sudo sysctl kernel.perf_event_paranoid=2"
