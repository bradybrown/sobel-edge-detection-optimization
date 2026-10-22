CXX      := g++
TARGET_NAME := lab4_sobel

BUILD_DIR := build
TARGET    := $(BUILD_DIR)/$(TARGET_NAME)

CPPFLAGS := $(shell pkg-config --cflags opencv4)
CXXFLAGS := -std=c++17 -O0 -Wall -Wextra
LDLIBS   := $(shell pkg-config --libs opencv4)

# Lab 4: Explicit sources keep the separate experiment main() functions apart.
SRCS := main.cpp sobel_filter.cpp
HEADERS := sobel_filter.hpp benchmark_utils.hpp

.PHONY: all clean traversal pixel_access

all: $(TARGET)

$(TARGET): $(SRCS) $(HEADERS) | $(BUILD_DIR)
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) $(SRCS) -o $(TARGET) $(LDLIBS)

# Rule to create the build folder if it doesn't exist
$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

# Lab 4, Part 2: Independent standard C++ traversal experiment.
traversal: $(BUILD_DIR)/trav

$(BUILD_DIR)/trav: traversal.cpp | $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) traversal.cpp -o $@

# Lab 4, Part 3: Independent Sobel-access experiment, without streaming.
pixel_access: $(BUILD_DIR)/pixel_access

$(BUILD_DIR)/pixel_access: pixel_access.cpp sobel_filter.cpp $(HEADERS) | $(BUILD_DIR)
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) pixel_access.cpp sobel_filter.cpp -o $@ $(LDLIBS)

# Cleans up the entire build directory in one command
clean:
	rm -rf $(BUILD_DIR)
