for t in 1 2 4 8; do
	(echo "BEFORE pool_${t}t"; vcgencmd measure_temp; vcgencmd get_throttled) >> results/thermal_log.txt
	./sobel_pool --iterations 150 --threads $t --input frame4k.png > /dev/null # warm-up
	for i in 1 2 3 4 5; do
		perf stat -e task-clock,cycles:u,instructions:u,cache-references:u,cache-misses:u \
			./sobel_pool --iterations 150 --threads $t --input frame4k.png
	done > results/pool_${t}t.txt 2>&1
	(echo "AFTER pool_${t}t"; vcgencmd measure_temp; vcgencmd get_throttled) >> results/thermal_log.txt
done
grep -h ms_per_frame results/pool_*t.txt
