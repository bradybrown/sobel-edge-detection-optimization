CXX      := g++
TARGET_NAME := lab4_sobel

BUILD_DIR := build
TARGET    := $(BUILD_DIR)/$(TARGET_NAME)

CPPFLAGS := $(shell pkg-config --cflags opencv4)
CXXFLAGS := -std=c++17 -O0 -Wall -Wextra
LDLIBS   := $(shell pkg-config --libs opencv4)

SRCS := $(filter-out traversal.cpp,$(wildcard *.cpp))
HEADERS  := $(wildcard *.hpp)

.PHONY: all clean traversal

all: $(TARGET)

$(TARGET): $(SRCS) $(HEADERS) | $(BUILD_DIR)
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) $(SRCS) -o $(TARGET) $(LDLIBS)

# Rule to create the build folder if it doesn't exist
$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

traversal: traversal.cpp | $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) traversal.cpp -o $(BUILD_DIR)/trav


# Cleans up the entire build directory in one command
clean:
	rm -rf $(BUILD_DIR)
