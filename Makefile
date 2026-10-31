CXX := g++
TARGET_NAME := lab5_sobel

BUILD_DIR := build
TARGET := $(BUILD_DIR)/$(TARGET_NAME)

CPPFLAGS := $(shell pkg-config --cflags opencv4)
CXXFLAGS := -std=c++17 -Wall -Wextra
LDLIBS   := $(shell pkg-config --libs opencv4)

# Current implementation
SRCS := main.cpp sobel_filter.cpp
HEADERS := sobel_filter.hpp benchmark_utils.hpp

# Lab 2 source files used for Part 5
LAB2_DIR := lab2_baseline
LAB2_SRCS := $(LAB2_DIR)/main.cpp $(LAB2_DIR)/sobel_filter.cpp
LAB2_HEADERS := $(wildcard $(LAB2_DIR)/*.hpp)

# Compiler configurations
O0_FLAGS := -O0
NOVEC_FLAGS := -O3 -fno-tree-loop-vectorize -fno-tree-slp-vectorize
O3_FLAGS := -O3
NATIVE_FLAGS := -O3 -march=native

# Each configuration has a separate executable.
O0_TARGET := $(TARGET)
NOVEC_TARGET := $(BUILD_DIR)/lab5_o3_novec
O3_TARGET := $(BUILD_DIR)/lab5_o3
NATIVE_TARGET := $(BUILD_DIR)/lab5_o3_native
LAB2_TARGET := $(BUILD_DIR)/lab2_o3

# Assembly files for inspecting the grayscale and Sobel functions.
O0_ASM := $(BUILD_DIR)/sobel_o0.s
NOVEC_ASM := $(BUILD_DIR)/sobel_o3_novec.s
O3_ASM := $(BUILD_DIR)/sobel_o3.s
NATIVE_ASM := $(BUILD_DIR)/sobel_o3_native.s

.PHONY: all part1 part2 part3 part4 part5 clean

# Default: build the current implementation with optimization disabled.
all: $(O0_TARGET)

# Part 1: Compare -O0 against -O3 with automatic vectorization disabled.
part1: $(O0_TARGET) $(NOVEC_TARGET)

# Part 2: Generate assembly for -O0 and non-vectorized -O3.
# Both grayscale and Sobel functions are in these assembly files.
part2: $(O0_ASM) $(NOVEC_ASM)

# Part 3: Compare non-vectorized -O3 against normal -O3.
# Generate assembly for checking whether SIMD instructions were produced.
part3: $(NOVEC_TARGET) $(O3_TARGET) $(NOVEC_ASM) $(O3_ASM)

# Part 4: Compare normal -O3 against -O3 -march=native.
# Generate assembly for inspecting processor-specific differences.
part4: $(O3_TARGET) $(NATIVE_TARGET) $(O3_ASM) $(NATIVE_ASM)

# Part 5: Compile Lab 2 and the current implementation with identical -O3 flags.
part5: $(LAB2_TARGET) $(O3_TARGET)

# Build the current implementation with -O0.
$(O0_TARGET): $(SRCS) $(HEADERS) Makefile | $(BUILD_DIR)
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) $(O0_FLAGS) $(SRCS) -o $@ $(LDLIBS)

# Build the current implementation with non-vectorized -O3.
$(NOVEC_TARGET): $(SRCS) $(HEADERS) Makefile | $(BUILD_DIR)
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) $(NOVEC_FLAGS) $(SRCS) -o $@ $(LDLIBS)

# Build the current implementation with normal -O3.
$(O3_TARGET): $(SRCS) $(HEADERS) Makefile | $(BUILD_DIR)
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) $(O3_FLAGS) $(SRCS) -o $@ $(LDLIBS)

# Build the current implementation for the local processor.
$(NATIVE_TARGET): $(SRCS) $(HEADERS) Makefile | $(BUILD_DIR)
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) $(NATIVE_FLAGS) $(SRCS) -o $@ $(LDLIBS)

# Build the Lab 2 baseline with normal -O3.
$(LAB2_TARGET): $(LAB2_SRCS) $(LAB2_HEADERS) Makefile | $(BUILD_DIR)
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) $(O3_FLAGS) $(LAB2_SRCS) -o $@ $(LDLIBS)

# Generate -O0 assembly without linking an executable.
$(O0_ASM): sobel_filter.cpp sobel_filter.hpp Makefile | $(BUILD_DIR)
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) $(O0_FLAGS) -S -fverbose-asm sobel_filter.cpp -o $@

# Generate non-vectorized -O3 assembly.
$(NOVEC_ASM): sobel_filter.cpp sobel_filter.hpp Makefile | $(BUILD_DIR)
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) $(NOVEC_FLAGS) -S -fverbose-asm sobel_filter.cpp -o $@

# Generate normal -O3 assembly.
$(O3_ASM): sobel_filter.cpp sobel_filter.hpp Makefile | $(BUILD_DIR)
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) $(O3_FLAGS) -S -fverbose-asm sobel_filter.cpp -o $@

# Generate assembly tailored to the local processor.
$(NATIVE_ASM): sobel_filter.cpp sobel_filter.hpp Makefile | $(BUILD_DIR)
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) $(NATIVE_FLAGS) -S -fverbose-asm sobel_filter.cpp -o $@

# Rule to create the build folder if it doesn't exist
$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

# Cleans up the entire build directory in one command
clean:
	rm -rf $(BUILD_DIR)
