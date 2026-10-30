#include "sobel_filter.hpp"
#include "benchmark_utils.hpp"

#include <chrono>
#include <iomanip>
#include <iostream>

// Change these settings here.
std::string video_name = "bbb_4k_60fps.mp4";

const int start_frame = 120 * 60; // Two minutes into a 60 FPS video
const int frames_to_process = 60;
const bool show_video = false;

const int width = 3840;
const int height = 2160;

int main(void) {
    using Clock = std::chrono::steady_clock;

    cv::VideoCapture cap(video_name);

    if (!cap.isOpened()) {
        std::cout << "Error: Could not open video file." << std::endl;
        return 1;
    }

    // Seek before timing so we avoid the black opening scene.
    if (!cap.set(cv::CAP_PROP_POS_FRAMES, start_frame)) {
        std::cout << "Error: Could not seek to the starting frame."
                  << std::endl;
        return 1;
    }

    // Lab 5: Allocate reusable buffers before timing.
    cv::Mat coloredFrame;
    cv::Mat resizedFrame(height, width, CV_8UC3);
    cv::Mat grayFrame(height, width, CV_8UC1);
    cv::Mat processedFrame(height - 2, width - 2, CV_8UC1);

    // Extra buffers for an untimed correctness check.
    cv::Mat referenceGray(height, width, CV_8UC1);
    cv::Mat referenceEdges(height - 2, width - 2, CV_8UC1);

    int num_frames_processed = 0;

    double total_gray_ms = 0.0;
    double total_sobel_ms = 0.0;
    double total_elapsed_ms = 0.0;

    bool outputs_match = true;

    while (num_frames_processed < frames_to_process) {
        bool success = cap.read(coloredFrame);

        if (!success) {
            std::cout << "\nReached the end of the video." << std::endl;
            break;
        }

        CV_Assert(coloredFrame.type() == CV_8UC3);

        // Capture and resizing are outside the measured region.
        cv::resize(
            coloredFrame,
            resizedFrame,
            cv::Size(width, height),
            0,
            0,
            cv::INTER_LINEAR
        );

        // Warm up the pipeline before the first measured frame.
        if (num_frames_processed == 0) {
            for (int warmup = 0; warmup < 2; warmup++) {
                makeGrayscalePtr(resizedFrame, grayFrame);
                applySobelPtr(grayFrame, processedFrame);
            }
        }

        // Lab 5: Measure grayscale and Sobel separately.
        // The middle timestamp ends grayscale and begins Sobel.
        auto start_gray = Clock::now();

        makeGrayscalePtr(resizedFrame, grayFrame);

        auto end_gray = Clock::now();

        applySobelPtr(grayFrame, processedFrame);

        auto end_sobel = Clock::now();

        // Calculate durations after both processing stages finish.
        double gray_frame_ms =
            std::chrono::duration<double, std::milli>(
                end_gray - start_gray
            ).count();

        double sobel_frame_ms =
            std::chrono::duration<double, std::milli>(
                end_sobel - end_gray
            ).count();

        double frame_elapsed_ms =
            std::chrono::duration<double, std::milli>(
                end_sobel - start_gray
            ).count();

        // Check the first measured frame against the .at() implementation.
        // This check is outside the timed region.
        if (num_frames_processed == 0) {
            makeGrayscale(resizedFrame, referenceGray);
            applySobel(referenceGray, referenceEdges);

            Difference gray_difference =
                compareOutputs(referenceGray, grayFrame);

            Difference sobel_difference =
                compareOutputs(referenceEdges, processedFrame);

            std::cout << "\nGrayscale correctness:\n";
            printDifference(gray_difference);

            std::cout << "\nSobel correctness:\n";
            printDifference(sobel_difference);

            if (gray_difference.pixels != 0 ||
                sobel_difference.pixels != 0) {
                outputs_match = false;
            }
        }

        std::cout << std::fixed << std::setprecision(3); // Only track 4 decimal points of precision
        // Original comment retained; setprecision(3) prints 3 decimal places.

        if (show_video) {
            double FPS = 1000.0 / frame_elapsed_ms;

            std::cout << "Gray: " << gray_frame_ms
                      << " ms\tSobel: " << sobel_frame_ms
                      << " ms\tTotal: " << frame_elapsed_ms
                      << " ms\tFPS: " << FPS << std::endl;

            cv::imshow("Lab5: Sobel Filter Output", processedFrame);
        }

        // Add to the total values after displaying the latest frame
        num_frames_processed++;
        total_gray_ms += gray_frame_ms;
        total_sobel_ms += sobel_frame_ms;
        total_elapsed_ms += frame_elapsed_ms;

        if (show_video && cv::waitKey(1) >= 0) {
            break;
        }
    }

    if (num_frames_processed == 0) {
        std::cout << "Error: No frames were processed." << std::endl;
        return 1;
    }

    // Print avg values for FPS Gray and sobel
    double average_gray_ms =
        total_gray_ms / num_frames_processed;

    double average_sobel_ms =
        total_sobel_ms / num_frames_processed;

    double average_total_ms =
        total_elapsed_ms / num_frames_processed;

    double average_FPS =
        1000.0 / average_total_ms;

    std::cout << "\n--- Lab 5 Results ---\n"
              << "Resolution: " << width << " x " << height
              << "\nFrames processed: " << num_frames_processed
              << "\nAverage grayscale time: " << average_gray_ms << " ms"
              << "\nAverage Sobel time: " << average_sobel_ms << " ms"
              << "\nAverage combined time: " << average_total_ms << " ms"
              << "\nProcessing FPS: " << average_FPS
              << std::endl;

    // Close window and free memory
    cv::destroyAllWindows();
    cap.release();

    if (!outputs_match) {
        return 2;
    }

    return 0;
}
