// Lab 4, Part 3: Compare Sobel .at() access against row-pointer access.
#include "sobel_filter.hpp"
#include "benchmark_utils.hpp"
#include <chrono>

// Change settings here, just like main.cpp. No command-line arguments needed.
std::string video_name = "bbb_4k_60fps.mp4";
const int start_frame = 120 * 60; // Frame 7200 at 60 FPS is two minutes in.
const int repetitions = 60;

int main(void) {
    using Clock = std::chrono::steady_clock;
    cv::VideoCapture cap(video_name);
    if (!cap.isOpened()) {
        std::cout << "Error: Could not open video file." << std::endl;
        return 1;
    }

    // Seek before reading: do NOT benchmark the black opening frame.
    // Seeking and video decoding are outside all timers.
    if (!cap.set(cv::CAP_PROP_POS_FRAMES, start_frame)) {
        std::cout << "Error: Could not seek to frame " << start_frame << std::endl;
        return 1;
    }
    cv::Mat coloredFrame;
    bool success = cap.read(coloredFrame);
    if (!success) {
        std::cout << "Error: Could not read frame " << start_frame << std::endl;
        return 1;
    }
    CV_Assert(coloredFrame.type() == CV_8UC3);

    int widths[3] = {640, 1280, 3840};
    int heights[3] = {480, 720, 2160};
    bool all_outputs_match = true;

    for (int resolution = 0; resolution < 3; resolution++) {
        int width = widths[resolution];
        int height = heights[resolution];
        cv::Mat resizedFrame(height, width, CV_8UC3);
        cv::Mat grayFrame(height, width, CV_8UC1);
        cv::Mat processedFrame(height - 2, width - 2, CV_8UC1);
        cv::Mat referenceFrame(height - 2, width - 2, CV_8UC1);

        // Lab 4, Part 3: Prepare one identical grayscale input outside timing.
        cv::resize(coloredFrame, resizedFrame, cv::Size(width, height), 0, 0, cv::INTER_LINEAR);
        makeGrayscale(resizedFrame, grayFrame);
        applySobel(grayFrame, referenceFrame); // Preserve baseline for correctness.
        for (int warmup = 0; warmup < 2; warmup++) {
            applySobel(grayFrame, processedFrame);
            applySobelPtr(grayFrame, processedFrame);
        }

        double total_at_ms = 0.0;
        double total_ptr_ms = 0.0;
        Difference total_difference;

        for (int trial = 0; trial < repetitions; trial++) {
            // Alternate which version runs first, as in main.cpp.
            // Both methods use the same input AND destination Mat.
            for (int run = 0; run < 2; run++) {
                int implementation = (trial + run) % 2;
                if (implementation == 0) {
                    auto start_sobel = Clock::now();
                    applySobel(grayFrame, processedFrame);
                    auto end_sobel = Clock::now();

                    double sobel_frame_ms = std::chrono::duration<double, std::milli>(
                        end_sobel - start_sobel).count();
                    total_at_ms += sobel_frame_ms;
                } else {
                    auto start_sobel = Clock::now();
                    applySobelPtr(grayFrame, processedFrame);
                    auto end_sobel = Clock::now();

                    double sobel_frame_ms = std::chrono::duration<double, std::milli>(
                        end_sobel - start_sobel).count();
                    total_ptr_ms += sobel_frame_ms;
                }

                // Check each result BEFORE the other version overwrites it.
                // These comparisons are not included in processing time.
                Difference difference = compareOutputs(referenceFrame, processedFrame);
                total_difference.pixels += difference.pixels;
                total_difference.maximum = std::max(total_difference.maximum, difference.maximum);
            }
        }

        std::uint64_t output_pixels = std::uint64_t(width - 2) * (height - 2);
        std::cout << "\nPart 3 | Input: " << width << 'x' << height
                  << " | Starting frame: " << start_frame
                  << " | Repetitions per method: " << repetitions << '\n';
        printTiming("cv::Mat::at()", total_at_ms, repetitions, output_pixels, total_at_ms);
        printTiming("Row pointers", total_ptr_ms, repetitions, output_pixels, total_at_ms);
        printDifference(total_difference);
        std::cout << "Differences aggregate over all checked outputs.\n"
                  << "Measured: Sobel only; grayscale, allocation and checks excluded.\n";
        if (total_difference.pixels != 0) {
            all_outputs_match = false;
        }
    }

    cap.release();
    if (!all_outputs_match) {
        return 2;
    }
    return 0;
}
