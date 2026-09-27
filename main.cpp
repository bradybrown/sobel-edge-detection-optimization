#include "sobel_filter.hpp"

#include <math.h>
#include <chrono>


std::string video_name = "bbb_4k_60fps.mp4";

int main(void) {
    cv::VideoCapture cap(video_name);
    if (!cap.isOpened()) {
        std::cout << "Error: Could not open video file." << std::endl;
        return -1;
    } 

    using Clock = std::chrono::steady_clock;
    long num_frames_processed = 0;
    double total_gray_ms = 0.0;
    double total_sobel_ms = 0.0;
    double total_elapsed_ms = 0.0;
    cv::Mat coloredFrame;
    
    while(true) {
        bool success = cap.read(coloredFrame);

        if (!success) {
            std::cout << "\nReached the end of the video." << std::endl;
            break;
        }

        auto start_gray = Clock::now(); 
        cv::Mat grayFrame = makeGrayscale(coloredFrame);
        auto end_gray = Clock::now();
        
        auto start_sobel = Clock::now();
        cv::Mat processedFrame = applySobel(grayFrame);
        auto end_sobel = Clock::now();

        double gray_frame_ms = std::chrono::duration<double, std::milli>(end_gray - start_gray).count();

        double sobel_frame_ms = std::chrono::duration<double, std::milli>(end_sobel - start_sobel).count();
        
        std::cout << "Gray: " << gray_frame_ms 
                << "ms\tSobel: " << sobel_frame_ms
                << "ms" << std::endl;
        
        double frame_elapsed_ms = gray_frame_ms + sobel_frame_ms;
        
        double FPS = (frame_elapsed_ms > 0.0) ? (1000.0/frame_elapsed_ms) : 0.0;
        std::cout << std::fixed << std::setprecision(3); // Only track 4 decimal points of precision
        std::cout << "FPS: " << FPS << "\n-------------------------------" << std::endl;

        imshow("Lab3: Sobel Filter Output", processedFrame);

        // Add to the total values after displaying the latest frame
        ++num_frames_processed;
        total_gray_ms += gray_frame_ms;
        total_sobel_ms += sobel_frame_ms; 
        total_elapsed_ms += frame_elapsed_ms;

        if (cv::waitKey(1) >= 0) {
            // Print avg values for FPS Gray and sobel
            std::cout << "Average Grayscale Time: " << (total_gray_ms / num_frames_processed) 
                      << "ms\nAverage Sobel Filter Time: " << (total_sobel_ms / num_frames_processed) 
                      << "ms\nAverage FPS: " << (1000.0 / (total_elapsed_ms / num_frames_processed)) << std::endl;
            break;
        }

    }

    // Close window and free memory
    cv::destroyAllWindows();
    cap.release();
    return 0;
}





