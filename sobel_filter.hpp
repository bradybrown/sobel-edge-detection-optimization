#ifndef _SOBEL_FILTER_HPP
#define _SOBEL_FILTER_HPP



#include <opencv2/opencv.hpp>


// Grayscale constants
constexpr float grayscale_R = 0.2126;
constexpr float grayscale_G = 0.7152;
constexpr float grayscale_B = 0.0722;


// Sobel Filter 3x3 neighborhood
constexpr int sobel_Gx[3][3] = {
    {-1,  0,  1},
    {-2,  0,  2},
    {-1,  0,  1}};

constexpr int sobel_Gy[3][3] { 
    {-1, -2, -1},
    { 0,  0,  0},
    { 1,  2,  1}};



cv::Mat applySobel(const cv::Mat &frame);

cv::Mat makeGrayscale(const cv::Mat &coloredFrame);

#endif
