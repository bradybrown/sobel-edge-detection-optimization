CXX = g++
INC = -I/usr/include/opencv4
LDLIBS = $(shell pkg-config --libs opencv4)
SRCS = bench.cpp grayscale.cpp sobel.cpp parallel.cpp pool.cpp parallel_tiles.cpp
HDRS = grayscale.hpp sobel.hpp parallel.hpp pool.hpp parallel_tiles.hpp

# original: scalar reference, no compiler optimization, sobel using .at() pixel access
FLAGS_ORIG = -O0 -Wall -pthread -DIMPL_ORIGINAL
# optimized: Lab 6 strip pipeline, row ptrs, threads chosen at run time
FLAGS_OPT = -O3 -Wall -pthread

all: sobel_original sobel_optimized sobel_pool sobel_tiles sobel_combined

sobel_original: $(SRCS) $(HDRS)
	$(CXX) $(FLAGS_ORIG) $(INC) $(SRCS) -o $@ $(LDLIBS)

sobel_optimized: $(SRCS) $(HDRS)
	$(CXX) $(FLAGS_OPT) $(INC) $(SRCS) -o $@ $(LDLIBS)

sobel_pool: $(SRCS) $(HDRS)
	$(CXX) $(FLAGS_OPT) -DIMPL_POOL $(INC) $(SRCS) -o $@ $(LDLIBS)

sobel_tiles: $(SRCS) $(HDRS)
	$(CXX) $(FLAGS_OPT) -DIMPL_TILES $(INC) $(SRCS) -o $@ $(LDLIBS)
sobel_combined: $(SRCS) $(HDRS)
	$(CXX) $(FLAGS_OPT) -DIMPL_COMBINED $(INC) $(SRCS) -o $@ $(LDLIBS)

# tile-count sweep: make sobel_combined_t3 -> combined with 3 tiles per band
sobel_combined_t%: $(SRCS) $(HDRS)
	$(CXX) $(FLAGS_OPT) -DIMPL_COMBINED -DTILES_PER_BAND=$* $(INC) $(SRCS) -o $@ $(LDLIBS)


clean:
	rm -f sobel_original sobel_optimized sobel_pool sobel_tiles sobel_combined sobel_combined_t*
