#!/bin/bash
# tilesweep.sh - effect of the number of column tiles per band (combined version, 4 threads)
# For each tile count N: build sobel_combined_tN, check correctness on all test images
# at 1/2/4/8 threads, then time it (warm-up + perf stat -r 5) and collect A72 memory events.
# Baseline (sobel_optimized) also gets the memory-event pass for comparison.
# Output -> results/tilesweep/
# Usage: ./tilesweep.sh [path/to/frame4k.png]   (run ./correctness.sh first: it creates the test images)

set -u
FRAME=${1:-results/correctness/images/frame4k_3840x2160.png}
TILES="1 2 3 4 8"
THREADS=4
ITERS=250
RUNS=5
REF=14409462579297467487
IMG=results/correctness/images
OUT=results/tilesweep
EV_MAIN=task-clock,cycles:u,instructions:u,cache-references:u,cache-misses:u
EV_MEM=l1d_cache_refill:u,l2d_cache_refill:u,l2d_cache_wb:u,bus_access:u   # separate pass: avoids multiplexing

[ -d "$IMG" ] || { echo "Run ./correctness.sh first (it creates $IMG)"; exit 1; }
# only user-space (:u) hardware events are used here, so the default perf_event_paranoid=2 is fine
mkdir -p "$OUT/refs"
make -s sobel_original sobel_optimized || exit 1
g++ -O2 -I/usr/include/opencv4 compare.cpp -o compare $(pkg-config --libs opencv4) || exit 1

get() { awk -v e="$1" '{n=$2; sub(/:.*/,"",n)} n==e {gsub(",","",$1); print $1; exit}' "$2"; }
cksum_of() { "$@" | grep -o 'checksum=[0-9]*' | cut -d= -f2; }

# reference checksum + reference output image for every test image (computed once)
echo "Computing reference outputs..."
declare -A REFSUM
for img in "$IMG"/*.png; do
	name=$(basename "$img" .png)
	REFSUM[$name]=$(cksum_of ./sobel_original --iterations 1 --threads 1 --input "$img" --dump "$OUT/refs/$name.png")
done

THERM=$OUT/thermal_log.txt; SUM=$OUT/summary.txt; MEM=$OUT/memory_events.txt; COR=$OUT/correctness.txt
: > "$THERM"; : > "$COR"
printf "%-6s %-10s %-8s %-8s %-8s %-5s %-10s %-10s %-9s %s\n" \
	tiles median_ms min_ms max_ms vs_t1 IPC instr/f_M refs/f_M miss/f_K correctness | tee "$SUM"
printf "%-10s %-14s %-14s %-14s %-14s\n" version l1d_refill/f l2d_refill/f l2d_wb/f bus_access/f > "$MEM"

memrow() {   # $1 = label, $2 = binary: memory-event pass, per-frame values
	local f=$OUT/${1}_mem.txt
	perf stat -r $RUNS -e $EV_MEM ./$2 --iterations $ITERS --threads $THREADS --input "$FRAME" > "$f" 2>&1
	awk -v l="$1" -v n=$ITERS -v a=$(get l1d_cache_refill "$f") -v b=$(get l2d_cache_refill "$f") \
	    -v c=$(get l2d_cache_wb "$f") -v d=$(get bus_access "$f") \
	    'BEGIN { printf "%-10s %-14.0f %-14.0f %-14.0f %-14.0f\n", l, a/n, b/n, c/n, d/n }' >> "$MEM"
}

cooldown() { while [ "$(vcgencmd measure_temp | grep -o '[0-9]*' | head -1)" -ge 60 ]; do sleep 10; done; }

echo "Memory events for baseline..."
cooldown
./sobel_optimized --iterations 50 --threads $THREADS --input "$FRAME" > /dev/null    # warm-up
memrow baseline sobel_optimized

T1=""
for n in $TILES; do
	bin=sobel_combined_t$n
	make -s $bin || exit 1

	# correctness: every test image, every thread count, checksum + pixel compare vs reference
	bad=0
	for img in "$IMG"/*.png; do
		name=$(basename "$img" .png)
		for t in 1 2 4 8; do
			o=$OUT/refs/out.png
			s=$(cksum_of ./$bin --iterations 1 --threads $t --input "$img" --dump "$o")
			px=$(./compare "$OUT/refs/$name.png" "$o" | grep -o 'diff_pixels=[0-9]*' | cut -d= -f2)
			r=PASS; { [ "$s" = "${REFSUM[$name]}" ] && [ "$px" = 0 ]; } || { r=FAIL; bad=$((bad+1)); }
			echo "tiles=$n $name threads=$t checksum=$s diff_pixels=$px $r" >> "$COR"
		done
	done
	if [ $bad -ne 0 ]; then
		printf "%-6s %s\n" $n "FAIL($bad) - not timed, see $COR" | tee -a "$SUM"; continue
	fi
	corr=PASS

	# timing (same protocol as scaling.sh)
	cooldown
	echo "BEFORE t$n $(date +%T) $(vcgencmd measure_temp) $(vcgencmd get_throttled)" >> "$THERM"
	./$bin --iterations 50 --threads $THREADS --input "$FRAME" > /dev/null                      # warm-up
	f=$OUT/t${n}_${THREADS}t.txt
	perf stat -r $RUNS -e $EV_MAIN ./$bin --iterations $ITERS --threads $THREADS --input "$FRAME" > "$f" 2>&1
	memrow "tiles_$n" $bin
	echo "AFTER  t$n $(date +%T) $(vcgencmd measure_temp) $(vcgencmd get_throttled)" >> "$THERM"

	ms=$(grep -o 'ms_per_frame=[0-9.]*' "$f" | cut -d= -f2 | sort -n)
	med=$(echo "$ms" | sed -n 3p); min=$(echo "$ms" | head -1); max=$(echo "$ms" | tail -1)
	[ -z "$T1" ] && T1=$med
	nbad=$(grep -o 'checksum=[0-9]*' "$f" | cut -d= -f2 | grep -vc "^$REF$")
	[ "$nbad" -eq 0 ] || corr="$corr,timing-ck-FAIL"

	awk -v n=$n -v med=$med -v min=$min -v max=$max -v t1=$T1 -v it=$ITERS \
	    -v cyc=$(get cycles "$f") -v ins=$(get instructions "$f") -v ref=$(get cache-references "$f") \
	    -v miss=$(get cache-misses "$f") -v c="$corr" 'BEGIN {
		printf "%-6s %-10.3f %-8.3f %-8.3f %-8.3f %-5.2f %-10.2f %-10.2f %-9.1f %s\n",
			n, med, min, max, t1/med, ins/cyc, ins/it/1e6, ref/it/1e6, miss/it/1e3, c }' | tee -a "$SUM"
done

rm -f "$OUT/refs/out.png"
echo; echo "Memory events (per frame, $THREADS threads):"; cat "$MEM"
echo; echo "Done. Results in $OUT/   Restore perf setting: sudo sysctl kernel.perf_event_paranoid=2"
