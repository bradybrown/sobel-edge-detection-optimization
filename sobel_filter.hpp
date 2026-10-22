#ifndef _SOBEL_FILTER_HPP
#define _SOBEL_FILTER_HPP



#include <cstdint>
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


// Lab 4, Part 1: Preallocate all destination buffers before timing.
void makeGrayscale(const cv::Mat &coloredFrame, cv::Mat &grayFrame);
void applySobel(const cv::Mat &frame, cv::Mat &sobelFrame);

// Lab 4: Part 3
void makeGrayscalePtr(const cv::Mat &coloredFrame, cv::Mat &grayFrame);
void applySobelPtr(const cv::Mat &frame, cv::Mat &sobelFrame);

// Lab 4: Part 5
void streamColorToSobel(const cv::Mat& coloredFrame,
                        cv::Mat& sobelFrame, cv::Mat& grayRows);

#endif
