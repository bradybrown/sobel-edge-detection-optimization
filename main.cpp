#include "sobel_filter.hpp"
#include "benchmark_utils.hpp"

#include <math.h>
#include <chrono>

// Change these settings here; no command-line arguments are needed.
std::string video_name = "bbb_4k_60fps.mp4";
const int start_frame = 120 * 60; // 2 minutes * 60 seconds/minute * 60 FPS = 7200
const int frames_to_process = 60;
const bool show_video = false; // Set true to display both edge images.

// Lab 4, Parts 1, 5 and 6: Full-frame baseline versus three-row streaming.
int main(void) {
    using Clock = std::chrono::steady_clock;
    int widths[3] = {640, 1280, 3840};
    int heights[3] = {480, 720, 2160};
    bool all_outputs_match = true;
    bool stop = false;

    for (int resolution = 0; resolution < 3; resolution++) {
        int width = widths[resolution];
        int height = heights[resolution];
        cv::Size input_size(width, height);

        cv::VideoCapture cap(video_name);
        if (!cap.isOpened()) {
            std::cout << "Error: Could not open video file." << std::endl;
            return 1;
        }

        // Lab 4: Begin at the same two-minute scene for every resolution.
        // This frame number assumes the supplied BBB video is 60 FPS.
        // Seeking happens BEFORE timing; cap.read() reads from here onward.
        if (!cap.set(cv::CAP_PROP_POS_FRAMES, start_frame)) {
            std::cout << "Error: Could not seek to frame " << start_frame << std::endl;
            return 1;
        }
        std::cout << "\nResolution: " << width << " x " << height
                  << " | Starting frame: " << start_frame << std::endl;

        // Lab 4, Part 1: Allocate once, then reuse these buffers for every frame.
        cv::Mat coloredFrame;
        cv::Mat resizedFrame(height, width, CV_8UC3);
        cv::Mat grayFrame(height, width, CV_8UC1);
        cv::Mat processedFrame(height - 2, width - 2, CV_8UC1);
        cv::Mat streamedFrame(height - 2, width - 2, CV_8UC1);
        cv::Mat grayRows(3, width, CV_8UC1);

        // These two extra buffers check the pointer baseline against .at().
        cv::Mat referenceGray(height, width, CV_8UC1);
        cv::Mat referenceEdges(height - 2, width - 2, CV_8UC1);

        int num_frames_processed = 0;
        double total_baseline_ms = 0.0;
        double total_stream_ms = 0.0;
        Difference total_difference;

        while (num_frames_processed < frames_to_process) {
            bool success = cap.read(coloredFrame);
            if (!success) {
                std::cout << "\nReached the end of the video." << std::endl;
                break;
            }
            CV_Assert(coloredFrame.type() == CV_8UC3);
            // Resizing is preparation, so it is outside the processing timers.
            cv::resize(coloredFrame, resizedFrame, input_size, 0, 0, cv::INTER_LINEAR);

            if (num_frames_processed == 0) {
                // Warm up both pipelines twice, without recording their times.
                for (int warmup = 0; warmup < 2; warmup++) {
                    makeGrayscalePtr(resizedFrame, grayFrame);
                    applySobelPtr(grayFrame, processedFrame);
                    streamColorToSobel(resizedFrame, streamedFrame, grayRows);
                }
            }

            double baseline_frame_ms = 0.0;
            double stream_frame_ms = 0.0;

            // Run both versions on THIS SAME FRAME before reading another frame.
            // Even frames: baseline first. Odd frames: streaming first.
            // Swapping the order helps avoid always giving one version an advantage.
            for (int run = 0; run < 2; run++) {
                int implementation = (num_frames_processed + run) % 2;

                if (implementation == 0) {
                    // Lab 4, Part 1: Time the complete baseline pipeline.
                    auto start_baseline = Clock::now();
                    makeGrayscalePtr(resizedFrame, grayFrame);
                    applySobelPtr(grayFrame, processedFrame);
                    auto end_baseline = Clock::now();

                    baseline_frame_ms = std::chrono::duration<double, std::milli>(
                        end_baseline - start_baseline).count();
                } else {
                    // Lab 4, Part 5: Time the complete streaming pipeline.
                    auto start_stream = Clock::now();
                    streamColorToSobel(resizedFrame, streamedFrame, grayRows);
                    auto end_stream = Clock::now();

                    stream_frame_ms = std::chrono::duration<double, std::milli>(
                        end_stream - start_stream).count();
                }
            }

            // Lab 4, Part 6: Compare every output, outside the timed region.
            Difference frame_difference = compareOutputs(processedFrame, streamedFrame);
            total_difference.pixels += frame_difference.pixels;
            total_difference.maximum = std::max(total_difference.maximum, frame_difference.maximum);

            if (num_frames_processed == 0) {
                // Preserve the original .at() output for an additional baseline check.
                makeGrayscale(resizedFrame, referenceGray);
                applySobel(referenceGray, referenceEdges);
                Difference gray_difference = compareOutputs(referenceGray, grayFrame);
                Difference edge_difference = compareOutputs(referenceEdges, processedFrame);
                if (gray_difference.pixels == 0 && edge_difference.pixels == 0) {
                    std::cout << ".at()/pointer reference check: PASS\n";
                } else {
                    std::cout << ".at()/pointer reference check: FAIL\n";
                    all_outputs_match = false;
                }
            }

            std::cout << std::fixed << std::setprecision(3); // Only track 4 decimal points of precision
            // Original comment retained: setprecision(3) actually prints 3 decimals.
            if (show_video) {
                double baseline_FPS = 1000.0 / baseline_frame_ms;
                double stream_FPS = 1000.0 / stream_frame_ms;
                std::cout << "Baseline FPS: " << baseline_FPS
                          << "\tStreaming FPS: " << stream_FPS << std::endl;
                cv::imshow("Lab4: Full-frame Sobel", processedFrame);
                cv::imshow("Lab4: Three-row streaming Sobel", streamedFrame);
            }

            // Add to the total values after displaying the latest frame
            num_frames_processed++;
            total_baseline_ms += baseline_frame_ms;
            total_stream_ms += stream_frame_ms;

            if (show_video && cv::waitKey(1) >= 0) {
                stop = true;
                break;
            }
        }

        if (num_frames_processed == 0) {
            std::cout << "Error: No frames decoded at the requested starting point.\n";
            return 1;
        }

        // Print avg values for FPS Gray and sobel
        // Lab 4: Each reported time includes BOTH grayscale and Sobel processing.
        std::uint64_t output_pixels = std::uint64_t(width - 2) * (height - 2);
        std::uint64_t input_pixels = std::uint64_t(width) * height;
        std::cout << "Frames per implementation: " << num_frames_processed << '\n';
        printTiming("Baseline (full-frame pointers)", total_baseline_ms,
                    num_frames_processed, output_pixels, total_baseline_ms);
        printTiming("Streaming (three rows)", total_stream_ms,
                    num_frames_processed, output_pixels, total_baseline_ms);
        printDifference(total_difference);
        if (total_difference.pixels != 0) {
            all_outputs_match = false;
        }

        std::cout << "Intermediate storage: baseline=" << input_pixels
                  << " bytes; streaming=" << 3 * width << " bytes\n"
                  << "Input=" << 3 * input_pixels << " bytes; output=" << output_pixels << " bytes\n"
                  << "Baseline ideal minimum pixel bytes/frame=" << 5 * input_pixels + output_pixels
                  << "; source-level pixel accesses=" << 4 * input_pixels + 10 * output_pixels << '\n'
                  << "Measured: grayscale + Sobel only. Verification storage is extra.\n";

        // Close window and free memory
        cv::destroyAllWindows();
        cap.release();
        if (stop) {
            break;
        }
    }

    if (!all_outputs_match) {
        return 2;
    }
    return 0;
}
