#ifndef LAB4_BENCHMARK_UTILS_HPP
#define LAB4_BENCHMARK_UTILS_HPP

// Lab 4, Parts 3 and 6: Shared timing and correctness conventions.
#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iomanip>
#include <iostream>
#include <string>
#include <opencv2/opencv.hpp>

// Two correctness measurements returned by compareOutputs().
// pixels: how many pixels differ; maximum: largest absolute difference.
struct Difference {
    std::uint64_t pixels = 0;
    int maximum = 0;
};

// Lab 4, Parts 3 and 6: No allocation; also works for noncontinuous Mat ROIs.
inline Difference compareOutputs(const cv::Mat& reference, const cv::Mat& output) {
    CV_Assert(reference.type() == CV_8UC1 && output.type() == CV_8UC1);
    CV_Assert(reference.size() == output.size());
    Difference result;
    for (int y = 0; y < reference.rows; ++y) {
        const uchar* expected = reference.ptr<uchar>(y);
        const uchar* actual = output.ptr<uchar>(y);
        for (int x = 0; x < reference.cols; ++x) {
            const int delta = std::abs(int(expected[x]) - int(actual[x]));
            if (delta != 0) {
                result.pixels++;
            }
            result.maximum = std::max(result.maximum, delta);
        }
    }
    return result;
}

inline void printDifference(const Difference& result) {
    std::cout << "Differing output pixels: " << result.pixels
              << "\nMaximum absolute pixel difference: " << result.maximum
              << "\nBit-for-bit identical: " << (result.pixels == 0 ? "Yes" : "No")
              << '\n';
}

// Ordinary shared printing function; all arithmetic happens after timing.
inline void printTiming(const char* name, double totalMs, int frames,
                        std::uint64_t outputPixels, double baselineMs) {
    double average_frame_ms = totalMs / frames;
    double nanoseconds_per_pixel = average_frame_ms * 1000000.0 / outputPixels;
    double processing_FPS = 0.0;
    double speedup = 0.0;
    if (totalMs > 0.0) {
        processing_FPS = frames * 1000.0 / totalMs;
        speedup = baselineMs / totalMs;
    }
    std::cout << std::fixed << std::setprecision(4)
              << name << ": " << average_frame_ms << " ms/frame, "
              << nanoseconds_per_pixel << " ns/output pixel, "
              << processing_FPS << " processing FPS, "
              << speedup << "x speedup\n";
}
#endif
