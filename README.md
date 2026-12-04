# Lab 7 - Performance Counters for Grayscale + Sobel

Aram Sodhi and Brady Brown

## Platform
Raspberry Pi 4 Model B Rev 1.4 (4x Cortex-A72), Debian 13 (trixie), kernel 6.18.60+rpt-rpi-v8,
g++ 14.2.0, perf 6.18.60, OpenCV 4.10.0. Full record in `results/system.txt`.

## Dependencies
g++ (C++17), OpenCV 4 (`libopencv-dev`), pkg-config, pthreads, `linux-perf`.

## Build
```
make
```
Builds two executables from the same sources:

| Executable | Flags | Kernel |
|---|---|---|
| `sobel_original` | `-O0 -Wall -pthread -DIMPL_ORIGINAL` | full-frame `convertToGrayscale` + `sobelAt` (`.at()` access), single-threaded |
| `sobel_optimized` | `-O3 -Wall -pthread` | `pipelineParallel`: per-strip grayscale + `sobelRow` (row pointers), N threads |

Both also use `-I/usr/include/opencv4` and `pkg-config --libs opencv4`.

Build the comparison tool with:
```
g++ -O2 -I/usr/include/opencv4 compare.cpp -o compare $(pkg-config --libs opencv4)
```

## Benchmark usage
```
./sobel_original  --iterations N [--threads 1] [--input frame.png] [--dump out.png]
./sobel_optimized --iterations N [--threads T] [--input frame.png] [--dump out.png]
```
The frame is loaded once before the loop, buffers are allocated once, and the loop runs only the
grayscale + Sobel kernel. The checksum (`cv::sum` of the output) is printed once after the loop.

## Correctness
```
./sobel_original  --iterations 1 --threads 1 --dump results/correctness/original.png
./sobel_optimized --iterations 1 --threads 1 --dump results/correctness/opt1t.png
./sobel_optimized --iterations 1 --threads 2 --dump results/correctness/opt2t.png
./sobel_optimized --iterations 1 --threads 4 --dump results/correctness/opt4t.png
./sobel_optimized --iterations 1 --threads 8 --dump results/correctness/opt8t.png
./compare results/correctness/original.png results/correctness/<each>.png
```
Results: `results/correctness/checksums.txt` and `results/correctness/image_diff.txt`.

## Performance counter runs
All runs: 500 iterations, `-r 5`, one untimed warm-up run per configuration first,
temperature/throttle check before and after each configuration (`vcgencmd measure_temp; vcgencmd get_throttled`,
logged in `results/thermal_log.txt`). Order: original, 1T, 2T, 4T, 8T.

`perf_event_paranoid` was 2 for the original and optimized-1T Sets A and B, then set to 1
(`sudo sysctl kernel.perf_event_paranoid=1`) before optimized-1T Set C and all later runs, and restored to 2 afterward.

```
# original
perf stat -r 5 -e cycles:u,instructions:u -- ./sobel_original --iterations 500 --threads 1 > results/original_cycles_instructions.txt 2>&1
perf stat -r 5 -e cache-references:u,cache-misses:u -- ./sobel_original --iterations 500 --threads 1 > results/original_cache.txt 2>&1

# optimized-1T
perf stat -r 5 -e cycles:u,instructions:u -- ./sobel_optimized --iterations 500 --threads 1 > results/optimized_1t_cycles_instructions.txt 2>&1
perf stat -r 5 -e cache-references:u,cache-misses:u -- ./sobel_optimized --iterations 500 --threads 1 > results/optimized_1t_cache.txt 2>&1
perf stat -r 5 -e task-clock,context-switches,cpu-migrations,page-faults -- ./sobel_optimized --iterations 500 --threads 1 > results/optimized_1t_os_activity.txt 2>&1

# optimized-2T
perf stat -r 5 -e cycles:u,instructions:u -- ./sobel_optimized --iterations 500 --threads 2 > results/optimized_2t_cycles_instructions.txt 2>&1
perf stat -r 5 -e task-clock,context-switches,cpu-migrations,page-faults -- ./sobel_optimized --iterations 500 --threads 2 > results/optimized_2t_os_activity.txt 2>&1

# optimized-4T
perf stat -r 5 -e cycles:u,instructions:u -- ./sobel_optimized --iterations 500 --threads 4 > results/optimized_4t_cycles_instructions.txt 2>&1
perf stat -r 5 -e task-clock,context-switches,cpu-migrations,page-faults -- ./sobel_optimized --iterations 500 --threads 4 > results/optimized_4t_os_activity.txt 2>&1

# optimized-8T
perf stat -r 5 -e cycles:u,instructions:u -- ./sobel_optimized --iterations 500 --threads 8 > results/optimized_8t_cycles_instructions.txt 2>&1
perf stat -r 5 -e task-clock,context-switches,cpu-migrations,page-faults -- ./sobel_optimized --iterations 500 --threads 8 > results/optimized_8t_os_activity.txt 2>&1
```

## Files
- Source: `bench.cpp`, `grayscale.cpp/.hpp`, `sobel.cpp/.hpp`, `parallel.cpp/.hpp`, `compare.cpp`, `Makefile`
- Input: `frame.png` (1920x1080)
- `results/system.txt` - uname, lscpu, g++ and perf versions
- `results/perf_list.txt`, `results/perf_events_check.txt`, `results/perf_access_test.txt` - event availability and access test
- `results/*_cycles_instructions.txt`, `*_cache.txt`, `*_os_activity.txt` - raw perf stat output (Sets A, B, C)
- `results/thermal_log.txt` - temperature and throttling before/after each configuration
- `results/hypothesis.txt` - hypothesis written before counter collection
- `results/correctness/` - checksums, image diffs, output images
