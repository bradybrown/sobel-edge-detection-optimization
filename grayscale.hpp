#ifndef GRAYSCALE_HPP
#define GRAYSCALE_HPP

#include <opencv2/opencv.hpp>

void grayRow(const cv::Vec3b* src, uchar* dst, int cols);
void convertToGrayscale(const cv::Mat& colorImage, cv::Mat& gray);

#endif

