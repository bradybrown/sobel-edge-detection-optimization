/************************************************************************
 * File: sobel_filter.cpp
 * 
 * Description: This will store the functions:
 *              - applySobel(): That applies the sobel filter to an image
 *              - makeGrayscale(): Converts RGB image into a grayscale image 
 *                         based on the ITU-R recommended algorithm
 * Author: Brady Brown & Aram Sodhi
 * 
 * Revisions: 
 *      - First version | 9/10/26: Implemented grayscale with the floating
 *                         floating point values of the ITU-R. Implemented 
 *                         sobel filter with a gradient magnitude 
 *                         calculated with sqrt(Gx^2 + Gy^2)
 *      
*************************************************************************/

#include <cstdint>
#include <cstdlib>
#include <iostream>

#include "sobel_filter.hpp"




/* 
    Applies the sobel filter.
    
    Returns an image that is (W-2) * (H-2). Smaller than the original resolution. 
*/
cv::Mat applySobel(const cv::Mat &frame) {
    CV_Assert(frame.type() == CV_8UC1); // First check that the frame is grayscale

    int newRows = frame.rows - 2;
    int newCols = frame.cols - 2;

    cv::Mat sobelFrame(newRows, newCols, CV_8UC1, static_cast<cv::Scalar>(0));

    // Operate on (almost) every pixel: output resolution = (w-2)(h-2)
    for (int y = 0; y < newRows; y++) {
        for (int x = 0; x < newCols; x++) {
            int sumX = 0; 
            int sumY = 0;
            
            for (int dy = 0; dy < 3; dy++) {
                for(int dx = 0; dx < 3; dx++) {
                    // For each pixel in the 3x3 neighborhood, apply the filter
                    uchar pixel = frame.at<uchar>(y + dy, x + dx);
                    sumX += pixel * sobel_Gx[dy][dx];
                    sumY += pixel * sobel_Gy[dy][dx];
                }
            }

            int gradient_magnitude = std::abs(sumX) + std::abs(sumY);
            int clamped = std::clamp(gradient_magnitude, 0, 255);
            
            sobelFrame.at<uchar>(y, x) = static_cast<uchar>(clamped);
        }
    } 

    return sobelFrame;

}

/* 
    Converts the colored frame into a grayscale one with the BGR values having 
    a varied impact on the translated gray pixel. 
    
    Returns a 1 channel cv::Mat object 
*/
cv::Mat makeGrayscale(const cv::Mat &coloredFrame) {
    CV_Assert(coloredFrame.type() == CV_8UC3); // First check that the frame is BGR

    
    cv::Mat grayFrame(coloredFrame.rows, coloredFrame.cols,  CV_8UC1, cv::Scalar(0));

     for (int y = 0; y < coloredFrame.rows; y++) {
        for (int x = 0; x < coloredFrame.cols; x++) {
            cv::Vec3b pixel = coloredFrame.at<cv::Vec3b>(y, x);
            uchar blue = pixel[0];
            uchar green = pixel[1];
            uchar red = pixel[2];

            uint16_t intermediate_gray_pixel = grayscale_R * red + grayscale_G * green + grayscale_B * blue;
            
            // Divide intermed value by 256 by shifting. Now it can fit into into a byte
            grayFrame.at<uchar>(y,x) = static_cast<uchar>(intermediate_gray_pixel >> 8);
        }
    }
    
     
    return grayFrame;
}
