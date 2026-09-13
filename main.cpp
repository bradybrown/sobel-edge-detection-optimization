#include "sobel_filter.hpp"

#include <math.h>


std::string video_name = "bbb_4k_60fps.mp4";

long num_frames_displayed = 0;  

int main(void) {
    cv::VideoCapture cap(video_name);

    if (!cap.isOpened()) {
        std::cout << "Error: Could not open video file." << std::endl;
        return -1;
    } 

    cv::Mat coloredFrame;
    
    while(true) {
        bool success = cap.read(coloredFrame);

        if (!success) {
            std::cout << "Reached the end of the video." << std::endl;
            break;
        }

        cv::Mat grayFrame = makeGrayscale(coloredFrame);
        cv::Mat processedFrame = applySobel(grayFrame);
        imshow("Lab2: Sobel Filter Output", processedFrame);

        if (cv::waitKey(1) >= 0) {
            break;
        }

    }

    // Close window and free memory
    cv::destroyAllWindows();
    cap.release();
    return 0;
}





