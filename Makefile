CXX      := g++
TARGET   := lab2_sobel

CPPFLAGS := $(shell pkg-config --cflags opencv4)
CXXFLAGS := -std=c++17 -O0 -Wall -Wextra
LDLIBS   := $(shell pkg-config --libs opencv4)

SRCS     := $(wildcard *.cpp)
HEADERS  := $(wildcard *.hpp)

.PHONY: all clean

all: $(TARGET)

$(TARGET): $(SRCS) $(HEADERS)
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) $(SRCS) -o $@ $(LDLIBS)

clean:
	rm -f $(TARGET)
