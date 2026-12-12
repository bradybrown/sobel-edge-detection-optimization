#!/bin/bash
# Correctness test: every implementation x thread count vs the reference (sobel_original)
# on the 4K frame plus small/odd-sized crops that expose boundary and partitioning bugs.
# Usage: ./correctness.sh [path/to/frame4k.png]
set -u
FRAME=${1:-results/correctness/images/frame4k_3840x2160.png}
DIR=results/correctness
IMG=$DIR/images
OUT=$DIR/outputs
mkdir -p "$IMG" "$OUT"

make -s sobel_original sobel_optimized sobel_pool sobel_tiles sobel_combined || exit 1
g++ -O2 -I/usr/include/opencv4 compare.cpp -o compare $(pkg-config --libs opencv4) || exit 1

# test images: W x H crops of real BBB content (offset into the frame so edges are present)
[ "$FRAME" -ef "$IMG/frame4k_3840x2160.png" ] || cp "$FRAME" "$IMG/frame4k_3840x2160.png"
for wh in 3x3 5x4 10x7 17x9 641x37 1921x11; do
	w=${wh%x*}; h=${wh#*x}
	ffmpeg -loglevel error -y -i "$FRAME" -vf "crop=$w:$h:1901:1003" "$IMG/crop_${wh}.png"
done

REPORT=$DIR/correctness_results.txt
: > "$REPORT"
printf "%-26s %-10s %-3s %-22s %-8s %-11s %s\n" image version thr checksum max_diff diff_pixels result | tee -a "$REPORT"

fail=0
for img in "$IMG"/*.png; do
	name=$(basename "$img" .png)
	ref="$OUT/${name}_reference.png"
	refsum=$(./sobel_original --iterations 1 --threads 1 --input "$img" --dump "$ref" | grep -o 'checksum=[0-9]*' | cut -d= -f2)
	printf "%-26s %-10s %-3s %-22s %-8s %-11s %s\n" "$name" original 1 "$refsum" - - reference | tee -a "$REPORT"
	for v in optimized pool tiles combined; do
		for t in 1 2 4 8; do
			o="$OUT/${name}_${v}_${t}t.png"
			sum=$(./sobel_$v --iterations 1 --threads $t --input "$img" --dump "$o" | grep -o 'checksum=[0-9]*' | cut -d= -f2)
			cmp=$(./compare "$ref" "$o")
			maxd=$(echo "$cmp" | grep -o 'max_diff =[0-9.]*' | grep -o '[0-9.]*$')
			npx=$(echo "$cmp" | grep -o 'diff_pixels=[0-9]*' | cut -d= -f2)
			if [ "$sum" = "$refsum" ] && [ "$npx" = "0" ]; then r=PASS; else r=FAIL; fail=1; fi
			printf "%-26s %-10s %-3s %-22s %-8s %-11s %s\n" "$name" "$v" "$t" "$sum" "${maxd:-?}" "${npx:-?}" "$r" | tee -a "$REPORT"
		done
	done
done

# 4K output PNGs are large; keep only the reference and the combined-4T output for inspection
find "$OUT" -name 'frame4k_*' ! -name '*_reference.png' ! -name '*_combined_4t.png' -delete

echo
if [ $fail -eq 0 ]; then echo "ALL PASS" | tee -a "$REPORT"; else echo "SOME FAILED" | tee -a "$REPORT"; fi
