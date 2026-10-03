#ifndef _SOBEL_FILTER_HPP
#define _SOBEL_FILTER_HPP



#include <opencv2/opencv.hpp>


// Grayscale constants (Fixed Point Approximations)
constexpr uint8_t grayscale_R = 54;
constexpr uint8_t grayscale_G = 183;
constexpr uint8_t grayscale_B = 18;


// Sobel Filter 3x3 neighborhood
constexpr int sobel_Gx[3][3] = {
    {-1,  0,  1},
    {-2,  0,  2},
    {-1,  0,  1}};

constexpr int sobel_Gy[3][3] { 
    {-1, -2, -1},
    { 0,  0,  0},
    { 1,  2,  1}};


cv::Mat makeGrayscale(const cv::Mat &coloredFrame);
cv::Mat applySobel(const cv::Mat &frame);

// Lab 4: Part 3
cv::Mat makeGrayscalePtr(const cv::Mat &coloredFrame);
cv::Mat applySobelPtr(const cv::Mat &frame);

// Lab 4: Part 5
cv::Mat streamColorToSobel(const cv::Mat& coloredFrame);

#endif
