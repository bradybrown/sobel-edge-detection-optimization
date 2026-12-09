for t in 1 2 4 8; do
	(echo "BEFORE baseline_${t}t"; vcgencmd measure_temp; vcgencmd get_throttled) >> results/thermal_log.txt
	./sobel_optimized --iterations 150 --threads $t --input frame4k.png > /dev/null # warm-up
	for i in 1 2 3 4 5; do
		perf stat -e task-clock,cycles:u,instructions:u,cache-references:u,cache-misses:u \
			./sobel_optimized --iterations 150 --threads $t --input frame4k.png
	done > results/baseline_${t}t.txt 2>&1
	 (echo "AFTER baseline_${t}t"; vcgencmd measure_temp; vcgencmd get_throttled) >> results/thermal_log.txt
done
grep -h ms_per_frame results/baseline_*t.txt
